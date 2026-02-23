#include "../src/utils/numeric.h"
#include "microtest.h"

TEST(sign_Postive) { ASSERT_EQ(sign(4), 1); }
TEST(sign_Zero) { ASSERT_EQ(sign(0), 1); }
TEST(sign_Negativ) { ASSERT_EQ(sign(-4), -1); }

TEST(floorToInt_Positive_BelowThreshold) { ASSERT_EQ(floorToInt(4.35f), 4); }
TEST(floorToInt_Positive_AboveThreshold) { ASSERT_EQ(floorToInt(4.98f), 4); }
TEST(floorToInt_Negativ_BelowThreshold) { ASSERT_EQ(floorToInt(-4.35f), -5); }
TEST(floorToInt_Negativ_AboveThreshold) { ASSERT_EQ(floorToInt(-4.98f), -5); }

TEST(safeInverse_Default) { ASSERT_EQ(safeInverse(0.0f), 1e30f); }
TEST(safeInverse_CustomDefault) { ASSERT_EQ(safeInverse(0.0f, 1e20f), 1e20f); }
TEST(safeInverse_Positive) { ASSERT_EQ(safeInverse(5.0f), 0.2f); }
TEST(safeInverse_Negative) { ASSERT_EQ(safeInverse(-5.0f), 0.2f); }

TEST_MAIN();
