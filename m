Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039300;
	b=ZndgdgKx9z21GeWsXqD4RSJEXXUapOfn/LroecuxLMHm3yCI0MUJ0i4jluehl/SEg6lU
	 Z8UNvJwMtUNow6Byh1oaAPWsIVODRfXIGco1vYTkvVkulxHtrq7VpxVOBQo41UIkrAUTo
	 a9JDOBFwqw5vWzB8AQHEW5gN5APG5xItWiNfqCeo3MaBfDhS1gA1/Lhid1Pd4v1dDv27k
	 6TMvSFR0Lld4MyFebdQdunUiKF2a36a0U9d+f4De1Q8u7oTpHFkHNjuT05w6hUI5mCPZg
	 esgRrrQlnFLKAJBN7HBk/7tK0Zwq9Efl3diQNgbe+U1u5AeUNg19pP+fPJN9lHTbhEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0IoqsYMmnFA=;
	b=uDjaVun9nubXFhKUAiUlImtBUZAUiUwTZotkRJzwjgRKzmtErWCCSP+LiwwnCyD8JQFf
	 J/NOq/co+Ro8lzD4VFEjgHjjgY+M0+vIaw82HZl8mbdkKnpbrnwEcEqLexZQ5MnuvuH/b
	 y9P+6n48naslgLinsZIkwZcKz8R/y3rHDhNqzk3/O7qXkkUuZur3uldzLCxUkmu9ybMGa
	 Y0Mr2oKlhJtwDZORN0NqOoAuo2nnyKNYXWy5gl9ZQyKtFbTlGe2EEQBM3v9sIlscUWXXv
	 xXoD415cjNLbm9ZVCfCeIWBYOhMmhgTJ/x1ZL0Zq8ICUb5kPYK7/kLWxQuEbyu1o2NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJZQgyYu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0YXzvUr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9189606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9189606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJZQgyYu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0YXzvUr
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3i3L1431390
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:48:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0Io
	qsYMmnFA=; b=MJZQgyYut7KD//6PoVKzypWuRjuOBDksgx3I/yF1Tc8U1uuaNbd
	3FcURvmltM5XQ9RVZZDBomc72aJmgueX5lpbtiteJLnikOL2D5usdk9LmHlLCr2F
	dTGo9CfdqxA/X0oZivxKaxkgcsCaKdi5R9ubsvXZeJQKzSmPVG+ZktuUKKEBgPEe
	VZ7mW5P/ZDFyqctKS2henf7C8HvM2KB+4y7aXPuAipYVNZbBiMj02wHdL9b8fNho
	jRQ6BMIg9Ei8HWHI3lYK560+WZhZEU/biHr+QHqNOs6Ydj48UqS8RnwtE5XTCNAL
	VfCnS8OwRAdBSOPgX0y4Kes9Xe5KsiGV4Yw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drcsv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:48:18 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386ad819860so4046153eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796039298; x=1796644098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0IoqsYMmnFA=;
        b=T0YXzvUrxLJw3AFtf5LusMtBTx56luObGFlCA47gBXfWr3OaCIWGpKML5tp5yIm/nE
         tcKK/CrsQBU53FgOkN/7g34g+X3pDoAzQrshNT5LXUU++Qqr89TXzMKiOllkIVXChc5L
         BfNcw8mG92XY99mSJZuPnAxGB2aZEj74KG8FWlKSpml8jj2Wp+1uN8O0rBOvwOp68F0G
         zdlseprkrhsSUFBTSGm/k5d1sodmQMjMZqdatBynfrufbEJldZ11ezlgNKoNBmeYpfma
         DJOqVq80eemE6tAHd+jdTO8qPmVJ/FRb+HbB2Q+HJBNY/E1HgPyk3Ztt8cjGptsEQeXE
         Qvlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039298; x=1796644098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0IoqsYMmnFA=;
        b=e5PSO6lrmxYSePf9yXHB9g+I4nCvp1Ju5ushOq1o5i9q+W4J0bQJA2l+kjozPpM6mB
         2CtSxI0599K3EdqzAWFG6wX5kk8FkgMK3vvoggoT97dHkOsT/S0FO5diRXczJyXoC7c0
         62h6QPU6/Z9Fo46Ayu/u6DG5G9MDd8S1MJZp53PLDHGRAVJTCOP04TQ3l9fzvQeikcnN
         lVNgwAtwcJu/QsnSnvYkBAUMC+i3NpUCwwtWq5MDbVl4C8ZRhC6dhXR+VJXMIMf8AC1X
         HmZPmmgHDKOsxDkCpMkzktOabrXQXDHK95fk6sGKtw6vGGQqY1sEYQ/FXoQEd47padhs
         yOLA==
X-Forwarded-Encrypted: i=1; AL+hErG+xHLwLObRF6HuaPMLV3K2IuibbhctuzIHOt06Tmm4nY499l7p3vdpsZKTVSyRZDdPXi1nHO9Fb6h0a4CX@vger.kernel.org
X-Gm-Message-State: APuU4Z+8UeK0fBdYuu8bEJ/rUv79310zAtYaywcc3qWMhQXK9dyNgknx
	LA9e4yy7x5OspkgWJOXckC1oubAdrJ/7U7LR/tKEkSllvSBy9CtFwT0G/0/k8qVUBFA2blG6ISp
	E1l3wzOQ/6QzK6CUO1oCSRy0QwJL0mZ+bbV4wHDtYkjdYg1kHw80UztyQm5/3KKVtfH8Z
X-Gm-Gg: AZFdTZfUaE8g7RqJqPtcwMTQDn5XXub0dnMVuyV2lW5+kfF+bZM/hoLnNkOc6tCfLHT
	NhsOiDhKGUf9Jw4ELwI9bbypHQ4sz9ZPIOdWuGrLJQ9WoH2iCwfttM1omwNbz5FnJmMW6H+Bh9+
	kXd2HxVcbqzumrOVTJ7lEaxWWEHfFiG275o1fNplxPnE5LSMDKHi7VsbdnDtHqX72OxjBRdgoSm
	teThs9xPqIgWPygmXBsY8arlMQ3WA0SLdLBqt1qffGk0ep+pmQQV8GnVy2g+AyNDymFhC/rirIm
	FtxR67OZRYy/GietVoiLBjmEm+mzvPnzjrXcONlmDjSG4nxueBUxPIirZn8iF6A2VC7YCxjck4X
	m0/I1uSPwGBe7NK9+vRxxHUfKBPzZVHxqBZDQMJZoebp8kRXOoqGH8bBk6EVjea1PIOVuUpu4vB
	ZsuRQ9jo+K4Sm7RjoL3q7j6zs4IU5XQPOeySJM
X-Received: by 2002:a05:7300:f68e:b0:383:d3d1:f31e with SMTP id 5a478bee46e88-3856e94760dmr31648201eec.6.1796039297819;
        Mon, 30 Nov 2026 03:48:17 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:383:d3d1:f31e with SMTP id 5a478bee46e88-3856e94760dmr31648182eec.6.1796039297333;
        Mon, 30 Nov 2026 03:48:17 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm169244660eec.3.2026.11.30.03.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:48:17 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, will@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH 2/5] iommu/qcom: Invalidate the same range on every context bank
Date: Mon, 30 Nov 2026 03:48:10 -0800
Message-Id: <20261130114810.770296-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 4cccIyt15rnPOt8sstiBRnqPtUFWWMmL
X-Proofpoint-GUID: 4cccIyt15rnPOt8sstiBRnqPtUFWWMmL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX0iVM7/El2FLj
 qB7x5eOfSIYKMCZ8BAJQiU4fOw4YwjUG347UY5YJ5reFXr9nY5AYwdysHVMqOvgVPaxVkSMUL3g
 sVICV1TlBh6utdl6CArg8KN5WdofgKX1zBhl6ZhRW5QfCzAtpanptsJVmESgIAn2aMINlpHdYr5
 +X5I1VNT9vW5e+i/ZD6kw4xuYiRmI81eT43w4y30e8pu32oJI8Qsk6Y0ambI+GHJP1HSevnRaLc
 pjBEd9tEysESIkcOIV8w2hBmnA80gudmagp+EhkBL5kzEJwK4jy6l4qOPUmh0lGktaDGs0milI/
 z0mbCgPQN/0WYeRZyYVeYXoqjplrc4MtWofKDDqJP7CX372e5iFyAVqQeNwuYRZAIb+9pXfHmjd
 ll9TUPz8OpHYkc1LYbVJ497kb7FXrEHT0L2QTiTBVufbnApr5r2EU9xFArhoZgi4Ca/E7+6YSxk
 MYKtHng3H9sveBEGcAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX3Ke5+YDRsdfA
 Toq8TtkeM+9GWHTu6xryrxVOtlVnYToKFQ11knthACxwRrwJKyCKFiy7j2QsOYNNF7WY6IO5Cp4
 3jqIqdvvS8haXpE8yiybUZwTt13m8e8=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d6282 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=WsxGCc7Tg8e2odjc1tkA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300046

qcom_iommu_tlb_inv_range_nosync() loops over the contexts of the
domain's fwspec, but updates its iova argument inside the loop: it ORs
the first context's ASID into it and advances it by the invalidated
size. The next context then starts from the end of the range with the
previous ASID masked off and re-ORed, so it invalidates
[iova + size, iova + 2 * size) instead of [iova, iova + size).

A master with more than one context bank therefore keeps stale TLB
entries for the unmapped range on every context but the first, which
allows DMA to reach memory that has already been unmapped.

Use a local address for each context.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Found by reading the code with the help of an LLM.

 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 96903cd9cfc2..c52e7a9f8233 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -156,12 +156,13 @@ static void qcom_iommu_tlb_inv_range_nosync(unsigned long iova, size_t size,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 		size_t s = size;
+		unsigned long addr;
 
-		iova = (iova >> 12) << 12;
-		iova |= ctx->asid;
+		addr = (iova >> 12) << 12;
+		addr |= ctx->asid;
 		do {
-			iommu_writel(ctx, reg, iova);
-			iova += granule;
+			iommu_writel(ctx, reg, addr);
+			addr += granule;
 		} while (s -= granule);
 	}
 }
-- 
2.34.1

