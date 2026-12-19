Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680960;
	b=o29AcDFKbr6B2eqdAqhnw0El50O5ExWczafrkF5Rvi7il5SsMQH/qfMX4cawfEvlbYas
	 PiX6Hmn7TU03pA63oAxAtjqpNoJ3TD5LbdGnR/6SpQ3Cyx+/0MwpImmBafA6oF8x5H7Wt
	 KvhhqVhhb5L76H1B4bKLc2XcDdOpWcdkqS+but5aqLO4DaSoPJF60Miy6LhNeW0L+v77Y
	 ZIi0Ph1A03d9q7qrLs07mENXiCT1Ry21JIucOyszrUPvmgqgWcymmMn/TGib1NZDkCsUj
	 oukD4d3H709XjWNR8ZyeD9wSQXCC5GagYj1+vtrYip0CO0EMJYLQZEm1OJzL3J4e+Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
	b=cX2+nd2H0Ti/Arq0FRmxZW6p/AJTo2n5QvgCmyWDwFRflyf/fZCN0wzHm7MjDkupexxF
	 YB5ryuEWOWXgJldpR4AYCSCRswUnCxxH99uw0URm/rDY9xzejdDoLZrSidtW3+WtZhvuM
	 2PTLpWNpuDThCQ0/B2r6nPG+/bO7C3HUiNA/3FNt2LUI1wgJcNuisGh9AEiRQJMIVoYz6
	 AKBVoWBZcDP9yhJzbNcCVodYubCU/Xb7Z/4H4OCZK9tAcZZquadVd0NgKjVYN9epnbIg7
	 Yikakf1UzxEHHE95IKyF4VLiKhXs7I7RRy9k7ODSB4VxDOuA8Oue/aTMaNxhhgrceCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0fifZC+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFQPHogX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E03606A33A
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E03606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0fifZC+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFQPHogX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u7mo427402
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=; b=O0fifZC++krO028T
	js55Ovd03QPl83ZJMsiq7r7e9TJ6cSSyiUmVrWq3xcw+o1/Q8tGJ+dUMWZvXxcpU
	05qxt3cuoNZsj0YojK5kvkk3qZhykpbgQMMjAXjPZwmVIu4fOGojG9Yfo74XumTc
	IEDBSRBG7PQulO6tf8LsVMMYVeFkxJB8Bga1N2ilck4iAu3Cx/YFeDKR/6WcbOzr
	vyQE15nqwa6eKZf5FTZ9rXCoOqq3MjYcOwOeaVBgCZaGyjMM2MqTP2TSNheCtMod
	zsiM86XZ1GTKES9T6Fh6gJcC1GHTz1lTNv+QfDWX6ns3PV1MiT9BG0BWXNIbBEzC
	Ip8wgg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs0wk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:18 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e82c0d587so508904485a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680958; x=1798285758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=UFQPHogXZTKCojqFYO4GKuxPLasPJQwPVYK1P/YwOVEDV73nm0NWdfJzb2xhPsTLfh
         66QV4xQuwqKbkRqDcH/lWFK1iotIySAumWsIR2jUPU6dtJC2gXM1WeQqr4e4Ok7aus2N
         0f9Rl2Dnjh1RDhvf00mVHl+nWHrrolF1ubO6vYzJom/KvhXmrcaA3IFrBh+/hywd+YBB
         Vu+SBDLiGJL0K2nrNUOJm72qHrrXm9eg8bob5Il8wHtdDuce7qivoG6rxpxKGbqrezXm
         zyRZw2orVx8M/QvCh14vfXXSrRba9pLWH0rhIee7TMzW2Ntjy2hp8f1DKjTedIAcbg0g
         n/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680958; x=1798285758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNcmxbJdReg36IX9PI18HwA8chjzTigqs+7aaWYgSeQ=;
        b=PZN5HRlfvJRzbHg9kz+i+citw9kdjWzl+Nc2sKoNBs5zb/Yz/7/aruso9/v4lzaWeJ
         y6AGZdGJN5T5qs6lctZflQdoWXYmSjsfkfHJpvBuU2iqLoo3eAR6iV7mCJv9qP+I2uJH
         OIfTLkcWKkbPfVLC/9VYrjFTJuEBz8KHp8HAUIfhZFPx3keN3OLJKMo8jg3sfTrf9ToD
         1gJH/f3z5npXnwlVZp8RF+yphqIwGWVY28p++8CJvVSmgC6bHPPoMnEfSBQVwlf2fe6s
         hSk9Xoqu54HvWgOdTfYGcvosHBKvsnbxem6p3AyaQ4W//apr2uI/YlJBKtHQ1ilZ39vz
         mTrw==
X-Forwarded-Encrypted: i=1; AL+hErH/P7ztWTseyf40bRzqVBf/MGGQ1toWy1nfGFV7coaSEGJT/3eJd3IBzxuz3XkMvzgDt+uc5Jq/o1hk70q6@vger.kernel.org
X-Gm-Message-State: AB4q+uFZmBnXag6+o7LOKfM8vJ63354gjIBoK+iGTcTHXJY8EWvrxMCR
	4O6pO7e4u1focmhUcKV6FCcPsHyjvmh0DAXrHbT+VqcUc4G/G3buT0yncnxq81eHtWPHuqkn0Y7
	vlOnDr/Vu1mnwIQ3gHalSTkIERCM9osgtm+ngjsBDG1CbGjeXRSgw0jmZl/cNlDaYFWYE
X-Gm-Gg: AZFdTZcI1R3YqPuE5/wFAlXRgxBWZBoAWNTa5ipdUdz8GWq8v3B97hnmK1rnvnw/Ecw
	YPTBxSoyPQoKCVJn1jmUXoIgwEIVIf7cc5D1joY3fSgGGA0FsA4dLEm1h8hOWdiA6XprLft5Zgw
	0EBSsG2y7t2PD5Ar1h+hSE3xZMGmoeeRiye0PDrLNmz18ATXYv+2Pg0g123djDjxw4qVchVj8Zf
	qG9S8XlqPpL+zfEEpzw1B5JiZcf1vEEf0Oyyh+5+Hse8qDelfMp6uTTbgAUoaeOl0CPCld9pFGJ
	mS/KtH8ghFEw4Jglw7QgRT0H50fDFDb0b1QxS1sEgwEsuNjjJH32MFSrFRRdYEQsdospFp+US2J
	+4Vwl6BR4nk1ovSG+DOhemNlI8eGzsiEzaD4V3xosl1EuGaVjvGmn76aycxVns/ohiIkNu9nJT3
	gSSHOCUp4DDfjQkrjoba1RDc/oflfKFJ52EDb5GlRSRS8n+u+5vsMKw5ITrQgMwYUpzXkAIAPZ
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250129585a.70.1797680957911;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:945:d852:1618 with SMTP id af79cd13be357-951ddf9395fmr250127285a.70.1797680957421;
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:52 +0200
Subject: [PATCH v2 05/18] iommu/qcom: don't touch suspended context banks
 from the shared IRQ
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-5-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2142;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5VWqUzKKsoPa7CmoPdVNt4rZITetu+uqHvViGSYc47Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8pfKy+ZONz08YMiMURg12x9iElbeDoQc5/l
 djDmaHl2kCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKQAKCRCLPIo+Aiko
 1WiTB/4/aezRdPtBYaZQMB0c0Ap2LhEj3Ym4ab1EwHTEF1MfLdqqnuAU8Bwd59i8tgHyuanwF7n
 gz3TCOD4Zq8LLSxzpcawOGY2RbPHPGF2W566ZvTGiAi9p0qsBgldSFY1l3lbMS3I2r0J67KIHrY
 bsZK91CNf1XARjWJ+hMxFEUa5PT/Ms0jQy0sX7RtnPRpFagDudlIKnjI8YYtSMMxlOcQEKWIVFP
 G6PeCn58Eys7UBStzsbGOlSPMUcdW2RL2VSj+JqdjxkbKarZNN3z0lsvvQX9HgVGvTT95rRSNqT
 LPrebWSbrs4NszNXXqJzr5V0rtGovpjr7iqjbKN/YKY/tdk4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX03Xh56Ae2HyV
 hY0F9JdmqTxw0KjIGqQEby7YNQs5bj/E2TlBM2aH62FMMn5my+WexyOsQhcihFrdA1efNzNXRA8
 Cvz+llTeEjv5kqok6PxYhgZiDe/tdtHdNJwiaVQ+YW6NQIS+z41jZGzh3BUxF6iEm0/Kd7nYRVy
 ieJYhnlLdaRiSEOm3lP/zlMB+FwIzxzp/VktIX9zjU/bnlLqVH/+XevqaEAps8pTIAl2Zj13aQf
 EQ4AkbvZxmbIBrfuU9d/pogalrlsnn1V2a/OyD3jHYgh2IdCLf3XP1hSXwEkdUBqee+MTuKOYo4
 2OO9U/YOvqN7hV2ahg2YeXtKBhDBrykXr41s1JJeEKE1ACYMYIGmyjmKzedGzCmCrxMTgDNXkHV
 LkMXM9g+lAQE3UTqjjItGwzRkT5kRiCiOmCa2Zjqe7JbODfuD5mRu9YuUpi2Hfukoh0CvF7z//I
 FQdHR1y9KUFzDl7KLfQ==
X-Proofpoint-GUID: Ley9MnMyMCidxxC2pX7ZowGheiFLycdN
X-Proofpoint-ORIG-GUID: Ley9MnMyMCidxxC2pX7ZowGheiFLycdN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX0kUBPZCg9ak1
 omo0kmz8aImdQWD4M34+l/qcDzsTFdjxswDYEMZmflJFeSphhkXGAqRzUWIu2qCPC46ae0zF7uO
 BeB9vqb5AD4rfurENNHnNUHwspPHRdo=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266f3f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Y49DhxChu-t1-W4O9gYA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The context fault interrupt is requested with IRQF_SHARED, so the
handler can run because of another device on the same line while the
IOMMU is runtime suspended. It then reads the FSR with the clocks off
and possibly the power domain collapsed, which on Qualcomm platforms
ends in a bus error rather than a harmless read. Nothing orders the
handler against runtime suspend either, so a running handler can also
have the clocks pulled from under it.

Only access the registers while holding a runtime PM reference taken
with pm_runtime_get_if_active(). A suspended IOMMU can't have raised the
interrupt, and holding the reference keeps it from suspending until the
handler is done.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index a54765620d23..8a2f803dc075 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -191,13 +191,18 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 {
 	struct qcom_iommu_ctx *ctx = dev;
+	struct device *iommu_dev = ctx->dev->parent;
+	irqreturn_t ret = IRQ_NONE;
 	u32 fsr, fsynr;
 	u64 iova;
 
+	if (pm_runtime_get_if_active(iommu_dev) <= 0)
+		return IRQ_NONE;
+
 	fsr = iommu_readl(ctx, ARM_SMMU_CB_FSR);
 
 	if (!(fsr & ARM_SMMU_CB_FSR_FAULT))
-		return IRQ_NONE;
+		goto out_put;
 
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
@@ -213,7 +218,12 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
 	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
-	return IRQ_HANDLED;
+	ret = IRQ_HANDLED;
+
+out_put:
+	pm_runtime_put(iommu_dev);
+
+	return ret;
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,

-- 
2.47.3

