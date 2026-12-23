Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985062;
	b=M1eTnCgSZOG5BotpRicW0+1OdUwwgGln3g43+QcLovKRN0jBloyh408+tkG7LZ82ETGh
	 EXOtot8RxeFYYPGvXn6I//Etp32rfwTAprnUWnRFFJtyNE6CeFE8Nhqv28FAtgHReEYU2
	 WnuIUQw5DrIOHXl8UU4+pozFY2VyMLyZ1D3MsEevHc+DHhIsUdgBKqmHFTc3feMXwyTRI
	 NT0QPNEE999rDobhs8H51G/LZ3onIEt3EMawmzTg7f4fe9cyBoduiUuuf85XvUR2vc2c5
	 r9egdO9T7iOfbc1kMCX73GR/odptRUR92/xG5qjrGGx3G7oAUiseZFeTAII3UPV1WEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
	b=bICLpSlAHpkLhr+06pcaPxWTS2Nir9pI6sak8TuD2GdwRm7fXPt5cWUUHtu1L+dbxV5j
	 aXj5ME1f1pKaIcKAkracrc9jvjBTx/ZUfYabGjxhinDclwGlOUbwDAT0TLnhyfEgU6BaD
	 lAJ/e75u8Q9sA+ek8yUveMI3KkFKJ2V9BmXJwl/1bwyyMlT64UqPEA+QqLcnn9Woh3kXn
	 2qIK1lw18Zz629kHdw8q4yP0BmTuLbdOmNWtfcgrJ9uFVeKOv0ClbuNFRZkYXNQeQqnzZ
	 n1WxMF9D7/qiZmGh7Y3lm/zbFIwQWzbIhY7E6Pag86+P5gQ0mf/1wgjqErptQF+SKzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuThoKl0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0JnClDy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF626606A339
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF626606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuThoKl0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0JnClDy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaqNI3719356
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=; b=LuThoKl0mbIrVu0P
	2+rpZPwepdLaCunYhPUGRUjXnetB8zKT77nvoVhM2gOKbS4hz2LuzexZbhaclnIK
	cHYB0Y09EgroshQkZO5K4YmSpI8/k83A/t92wA7i9R9/PMV1smPu1beLeYXr7N5N
	vpck8p2Po67ls6YVmr8huR/QSruB0PqE+05zsnT3954jrFSAmoMMqUXO1iaeT7bS
	o4cUf5ZftZojWmpgXWwBygxfLqgIZzlMQs5O/iFOeGMV87MAZdanDcgtrtZS7U2+
	BQ4610QUwuxYa/C3fmfkBnswnrqQ0VKhxMlI9g3AkhTsq1NDClSD6JWjOigYPJLy
	UJUVNg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc42tj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9541f7a9888so194680785a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985060; x=1798589860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=e0JnClDy9kDbr1j2YilQpl8sCrO1oCVd857xYSeX6YbPYnbC+PhFr/szayfAdq1d3w
         yBJO5fFP932TEXxs3c9y7JjJ92BAt8fCccGYls4zgFrVfIUNyw+ju51ZKiUsfCzf8zTY
         +0X7Ctp6AHFfTtr3uFrf1W3+Xa2lEbPN//hSYk+tikeEhMzilczkua7GZGyq/NpJsTVW
         XvzGzScWoUptrEC/eUkP9Li3/0SctW2QF4p2GD7whR7lYG35/TmwPGAmCPJj3hRsaiKU
         KpdF6Bh/yU/AdmUCWNIiX4eZIH5Dv3yyCeO4GgGFnxCRZpU5snLS+nHChRajWj+btgOM
         Rn+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985060; x=1798589860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=02bF/Bof9ci0u7MlcAKS/qlw+z6WlFFVLPo6diE0Tao=;
        b=058AFzPXH6jqcuWgrOGTwSajgSnXFR3S4Lnz2uU9uUn7noAf5lmM17dIs7eVUs8pPS
         3q89+YlwVBjSaj98cBmJMnIN2Wqxq5Lbmsdnvm7p/iHEPCq/r5GekeH1THEjyBWQh5v/
         d+5kIuuo6QasLQP7cixad4SMx2lFOyFkn3YinSOQDGll4k2OumMErU1cS95qjrPR1hKs
         6BDtR8eXd8eiTsrhaCjBrPIMGMDwoxcRW70WkJ5XiUUgdVKFz2e9+wkLYhfbtzInjjsG
         2N2dUk3WzGepv1AS6ZDM5kieHQle0gdbsIP/luAykXUzBu5oUMA8SY7AY5nSunRDPlaY
         jzZA==
X-Forwarded-Encrypted: i=1; AL+hErEqLECcDnPcnrGcDIggpEgrGbn4e0vyxPXvp1i75LvWwZctlB3PQKCmPvwwe7vZKBlZmKSxm3dNH+VA1o3z@vger.kernel.org
X-Gm-Message-State: AB4q+uFfHO1xFZfTGhQntgqjdgQ7+5wGTyy03l8rxnVMn5o3j2Y3Qu2H
	Fjc7EGj1RcDqQZW8ia1zhUbidPmU5oWRRsS+uYTuQnrc1a6Bk2MEV9vCHSwF3LN/VNzqoVYSfBu
	bBzb3Z6JUu1kHBYj4fQ//qik7HHWG/K1L4UBuSxw8YiDn1RbgcrmDmtwYC31xWwop92wx
X-Gm-Gg: AZFdTZfTktX6aG6cAK6ZItgOwyBq+LqlaAJmHfH8bzQS36dJ1ZrxQW1YLVj7J0Z1nKP
	DknapA+o78RPmPX8Pc9623Ys0g7zznjziz4A9UxMvLznd0es2lVJBGegjlrDRj2fBP6izhQd6D2
	UqS1M6KdCiSbR+8HPshzsCFF6/TEVDJzubia68uxABWQ6+loxdocbaM3hio2EqGSnUd0xBwHpw8
	DaEHfH3c6P7HiefXNFNbQLdeO6SeOW+gMMJIZct5OitdsT4TupoRrkWItQYmVbEb9MSK0aaCjKj
	dqAC4hMSkDd0ibjpEZCCS6jQZ6rW8xZnXgD4B9EeC0lOd1cnZFPnITn/8mfE4+QpSOQunIhS3GU
	hxVFBiCyBviiqKCJC9vqN1ud0XB5odOLaoj882sLBLmD73g3gMjpZ5uXOd+tIxt9Vte38lNwwPK
	v7+kYef398shgt3UXATL9ewSlDe41PfG/kEnDV/b23kX1y7c0GYQyxezXdgB2SBO/zbUw87Bz1
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733431985a.61.1797985059873;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
X-Received: by 2002:a05:620a:172a:b0:94c:b888:fdb7 with SMTP id af79cd13be357-9562e5cf490mr733425885a.61.1797985059340;
        Tue, 22 Dec 2026 16:17:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:59 +0200
Subject: [PATCH v3 05/19] iommu/qcom: don't touch suspended context banks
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-5-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3768;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uVg/8gzmtSOygKBOqyc6ccgd7vDDd/NHizb34RN+tzg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL/4ny/eOJXfc07/7s/RG+9RXzJIpWB9JTi6
 CroKCH/y22JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/wAKCRCLPIo+Aiko
 1WARCACaK+oSXfaULoZxKxSLXgXV0YDzfUZhCvqGAkLzNHgm/BKDADmXvnOKBtnwly6LAWK1/CJ
 FRMX7J0cCEZuPbKJKEE5M9FLFI5cNaUP5KvHdfGjVbz6cn4BhK2kzM5yZvhI4l88+d5gVvLVSUk
 aSLDBADXXO9gLZM8py5xQDmWbzNN+cc1vt6hqumiuyBvXBgCN9uGoB2EpfMDq1LJCBaUGxxhukt
 xat66x5aIKyz0AM2cM5Bd12VhHlPgninNul4c8/vIOafduNAooKv6jl3Xw5AbHKDYBEd+G9iEIj
 ofBhi3WxdZIYUCbl310KesETjnja7StpjqpeG9bE7oPSb0cY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: g690q_l63DMNQT8xqGhM508pvFRCczY_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7qKU3Gjl9sb0
 T+Ji9Uny/RiaeO4f+cyHPRMa/0ONZNY4c9vQTWPDNpKA0yCEv+zVIHc9mE72VWMC90nL/008ctr
 n8SWB6I6KfpZb2Bi/nV5FHVehrhRidkc4OOdvXD0oSWQ8/bguj5Y00xHdUrwNEnCZypAc91Gie0
 8Za2g6yjUSkhrLHNb8CMvdPOBuGJIs+eDa19AG31bOnaFCVZmwYS80sK50hPFbCUGJKjmeyf+Q2
 Oabhw67rBuRg9tr5+5Nes5sBQuavFKky1VV+wOjoIw1PU02yznHLuqP2HZPezKMJ6GTNMPlrCMd
 1CBslQ6gwFP8bfM+2g74zs1eO/UAbVaKVul+YRh9Bj8ujbXofp1onBdLzZxsNg17ij3L4hAPHjX
 8iyIxppeGceRaCYnRa5ZBmpT1DP7UJ6GE1shCl1aBi5/MefY+/EhwKoS57UfmcsFEqgWjfbIpld
 nG77C6mul3TnVCkJDrg==
X-Proofpoint-ORIG-GUID: g690q_l63DMNQT8xqGhM508pvFRCczY_
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b1324 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=MoXYhBvdWetROAcPBqQA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX26mQaNbONh3x
 sc3p7Gc9Xz7UJngHXHYdtbxr8QIWl4MPiSV2wy5Msi/LkzoPx8jg/Kye0ZJ+HQ4a/BXOfon2RJC
 SN6giGCa6x+ixXNxEgpUpQsmUJJt2KM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The context fault interrupt is requested with IRQF_SHARED, so the
handler can run because of another device on the same line while the
IOMMU is runtime suspended. It then reads the FSR with the clocks off
and possibly the power domain collapsed, which on Qualcomm platforms
ends in a bus error rather than a harmless read. Nothing orders the
handler against runtime suspend either, so a running handler can also
have the clocks pulled from under it.

Track whether the IOMMU is powered under a spinlock which the handler
holds while it accesses the registers, set once runtime resume has
enabled the clocks and cleared before runtime suspend disables them.

Runtime suspend does not handle a fault that is still pending when it
clears the flag: that would mean reading the FSR of every context bank
with interrupts disabled, and on MSM8974 that read on the Venus IOMMU
sometimes never completes, wedging the CPU at boot. A fault left pending
there is cleared when the context bank is next programmed.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 32dfbb04b002..2277ab8263fa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -51,6 +51,9 @@ struct qcom_iommu_dev {
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
+	/* protects powered against the shared fault IRQ */
+	spinlock_t		 pm_lock;
+	bool			 powered;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -189,9 +192,8 @@ static const struct iommu_flush_ops qcom_flush_ops = {
 	.tlb_add_page	= qcom_iommu_tlb_add_page,
 };
 
-static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 {
-	struct qcom_iommu_ctx *ctx = dev;
 	struct iommu_domain *domain;
 	u32 fsr, fsynr;
 	u64 iova;
@@ -218,6 +220,20 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t qcom_iommu_fault(int irq, void *dev)
+{
+	struct qcom_iommu_ctx *ctx = dev;
+	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(ctx->dev->parent);
+	irqreturn_t ret = IRQ_NONE;
+
+	spin_lock(&qcom_iommu->pm_lock);
+	if (qcom_iommu->powered)
+		ret = qcom_iommu_handle_fault(ctx);
+	spin_unlock(&qcom_iommu->pm_lock);
+
+	return ret;
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -827,6 +843,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	if (!qcom_iommu)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
+	spin_lock_init(&qcom_iommu->pm_lock);
 	qcom_iommu->dev = dev;
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -939,6 +956,12 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 	}
 
+	if (!ret) {
+		spin_lock_irq(&qcom_iommu->pm_lock);
+		qcom_iommu->powered = true;
+		spin_unlock_irq(&qcom_iommu->pm_lock);
+	}
+
 	return ret;
 }
 
@@ -946,6 +969,10 @@ static int __maybe_unused qcom_iommu_suspend(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
 
+	spin_lock_irq(&qcom_iommu->pm_lock);
+	qcom_iommu->powered = false;
+	spin_unlock_irq(&qcom_iommu->pm_lock);
+
 	clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
 
 	return 0;

-- 
2.47.3

