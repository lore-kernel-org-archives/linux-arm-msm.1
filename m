Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680958;
	b=x5q5pJU3yxjuw0//L1qizpykpnPyzXqpkq+iWeMIBDZkaUSqK3PIRH41WltU7TaarLm/
	 rwfHyc0SsXh5kfpUv1ahex22p5AU//HZ4PmXa/TDpPO6s8ATQ2AfWkhBHuzYfAdT5Fe6p
	 744+EmdjwV7ij2WD3X0ssKa8Tjzq9bPmv15ZGauqRCENDrMYexIP6G7pKP8yOGlzdgLDK
	 aKQU6JNO7WGzLA7q6HuH/TZmZjvTiol+WkeJw/d2/PHHkaVs9WfLdm6SWlsVBGS+FZqHx
	 nLR3fRiLpxaOFtv/cn14798bJEKX/cLUXa9fWgGkZnc40F88BSswHub9ilUkhWjaNZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
	b=XCbV4zopt3mefwaY9IDVK9PYfKzDhl8svmrGV7oNQmKIg0uZIw4iAxUwjyB+nL/FH3eR
	 8HiWsOo4cGxLULl4mVaqer10VsE6PKGBmC8liUaAsv0YCjSuwquJp9WyoW+k628xfItx8
	 ty7w/kHnQgdfErAC1QRzI81sd6nUo9gIfWeDuBP/Ciilev37WevpRuEAMAA37wUDxTpf6
	 PSqEqgqwFMJwPvpGMy+bhNl0zypCvZvSx796CisPg5iv4586GqIJAMcghlCiI8UVHu/8h
	 ujdX/+V/l8l+NQq/WRunRuP4/JAr9Py2+dDEkQ0DUvsGfCuFaFYvhHKO+SPvS3PZcoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJPodTQk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DCYIV0Vv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FBE606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FBE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJPodTQk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DCYIV0Vv
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uYxp430555
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=; b=WJPodTQkmJpuSffr
	tpU5cj5T4/D4UWQpUS/QLOwO+A/irSAr3iuaVJvZiHm5057n5uw5UF4ar+s+xTSV
	QnQZ3tIFRq11EpNE8ZzMoPv2k7/nOQS43yIDutT2IKFO1HhHcvjnwtNuQOdIH3K7
	8agEJrs3vRbJI17SABbar1VfLCnqf9NKy4YF2+OSi7m+OcA63HRzxW6HVbuH6CLn
	bCdZ2Rkcbb/c4ULod7XvHq+iUzE9cHTbPuN7+2LqiqXnE9/1WcqYSIFPXXQrUslj
	yuWGH5alIuz6kmfUu1e9XvhUjliLragjDMgp3WMDTbUq8yw4gefLkMNx86uZDy0D
	PxhGDg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs0wg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9525571f5ccso48241685a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680956; x=1798285756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=DCYIV0Vv2y8mEeD8Vh1+LA2Ynb1/dZbUy9UacOeogw+DrzxHHPO9rLYw/2O76E5QBJ
         395zAiSbMBMjjvPIVn80UCKvHN0WITefPOc5+edO6nIdmFo12bjge7fv2r21Tx0BOP1d
         EXl7gmFEl9Kjil1XufBUw5YUPMg8gbPs2T76rGw7vuY5GmWe1Qco+8Py2n5lethwfJ7w
         LeLrolV0WREvIBad/dC2N++SUsGjZ2Uy5LphUuEF8y3oWAJk9LjCdryBRMdXrNZMTa7u
         IdTfEnT5Q3/hXnMe/vO8TPr9jClsoPatY0dYWOdDnFxd4dSckdJE/By0Rx/Dw/QJJHpU
         mmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680956; x=1798285756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=uGFl2suxGZ8FlxRvIA6+V6pdgQl9uEPPAClooiCnfHJtoZCGz8Tk+Z1OJrfYSAlh+U
         ZfXc6JYT00l59b3AzUihlPSQR591LBb5xoBHumeh4Q4p+3E+6U7gvMR40nA+sSaJ+EhN
         UtPwyl51g1VGqopZ/By9P19VZPkIgKdG2BX78dQ4CzOWxYt/aYThQ9XGNa4YcsiHbQ02
         7U6rIPZTrLgDQlGjv5RaphW9Frr3xiFtLivPu0NVZzLpk1Ki1XkRK0DWl4YsVSIIfagm
         6noONyIzjkBHeFg2qO5Rgf+vi8k3oIUK1VICUooGI9zBT7fro2uOwgDgwjr5b26Purej
         p8ig==
X-Forwarded-Encrypted: i=1; AL+hErEW7HKkL5h95I0jmO0hUb7gFy1ir3Pmno0tCq+BYTfPWvNU1lpCl49Zxll28ddyseTfBXL55xZYgyUm8v3S@vger.kernel.org
X-Gm-Message-State: AB4q+uFM8bEcqCABnij3ylP2cVIx5oa8MOL86MpXPMHL6z26JDs6YmOi
	vQQsY5BCRviin8swig2KxY4X/Mc0uS0EOOi2Lnh1C+t3+XTF4YaB5bh6wYMR4KUi34AbPgjSdHn
	J5TSJYoIaPPcsUApKqq834EM+vkRmJ0OmKBrtwMcFZRkN6iHmtvgiBgglOPBg7hX8vXQ0
X-Gm-Gg: AZFdTZcsVG8bZxNqRu14xzaDNt/7bkZEc/50eBXuFRYvAPW+IshyCAa6Ly4pNo6VZ5z
	DfjcG979H7gAbVkpwpBOSvsOrr659fSGZWCGQh2WIQ56jLpgLcayzJuoa6B2lydVVyXTNGjxvWF
	e96KSELGyvURl0xXK0RjvRYDEt/ZX+tvmIAiCXaDsEsCkheephZ+NjYiuF0CcfJnPOJeLKGxS+6
	sn3arjdplGwZDQZGj0gg6F6NIOHg0lrNeeo3svnE+GM5Ww3hYwdUsSw89O93K6cZz1Od4CJW8fE
	xj29QI6/P3K4fquepD4ZMd6s6NVfC2PsBOCzuEz0Qkf0ugyU6SNT77rqPit+J0x/VrtzIDjRZA+
	BiSz50H5XswSc96POTkm+oQ8Y0Ur3OxEd5O/Ozh/R8lB6rfsLI/sXrv22APWnt7f5nrU50MZ2Ey
	fapCKAohnEKJ54kAOXivwqufpO8AQLMUKQRYxpfa4jIWBaomp+vW3YBsqffTOATWpeDskZ4wOA
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101773285a.83.1797680956054;
        Sat, 19 Dec 2026 03:49:16 -0800 (PST)
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101770485a.83.1797680955608;
        Sat, 19 Dec 2026 03:49:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:51 +0200
Subject: [PATCH v2 04/18] iommu/qcom: don't report faults on context banks
 without a domain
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-4-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1247;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=e1fGyEYXsJXlB48pNkCXV5HUbMtthePuVtnFOs9J6+M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8ogPx86geOZLLJFBV7iUoBNqxi5NuOH+hMv
 Q9JIwNWLTmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bYvCACeYBx6McyuW1utmlHD0T15KeYJIiyacjzB12cFON7ghsX9JoGVsF9lSDR0kf+4GTkAMuI
 dFmZ/cdgXzupRzCWILMCAl4mM2rzNCxLwmXJnZ2Rzx7YuhjlXEhhfWrhMqTiPiC8sbyChLt3Vo/
 H7pu9MYRDpdeetvhOn1Gnns1qwBcAG9egdJhWZJfe8S0l4Sx9SDWVualnjEr4lm8PKp6b01epkl
 1NuKFBMXJBGoqsxi3+xdk7eVVqGI5m6BevLyGP0xPnwSJRmAnfDllA8XpZCQjBQ4tAX1gH+YTTz
 mgm9qTmKn3tVYMIAyMxruhO0Q1Gif0Nw1lwU6R4w35pxMaZE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX6sCL43AQgvLk
 u8H7wgOwksgkSAmFBRxDhti205xwVeXuSkbC5MH2+ls9k8j9dnBSd94wjKhxJYuqxf+hObGbVYP
 4vC1K92i26I5GDW978DHlQqb2XqplwskOenT9j9UssADS812FwE4RwzyZfYHlSRqTqQ6LbJuRjp
 QOmb9Zjx3B3TZoalE31u46sUMURzRaFsyXZbowUMu5gMltnzZslVN0zpfIy0UF7feRe9EKRMZ/u
 Qu/UaEHt1bWGdkMCMItO4wYn8VIb5jGXUBWNrXcypkxJRxOvGOINb8AjAA4FFIdNBwRWRnF0Rwm
 P6oy+z3i/+FjlKNBlfZrK16QXQYKy2Bfw48W8n1MZl+f1Ex6+/u7v2EiRWB1oyW8NZ2qzNLEWzN
 ib32Gh4NJnUIFwzIiIxTUABc7SvCzP9j3pnEsed7tbf+OF6VVZ+gySZRqD6Xs2+6Jg9DnYXuYZX
 wh6A0wkXP1XW/nPBXbg==
X-Proofpoint-GUID: wk1AHasfFqQo4J5wMIpvxrCoNxtKYbQK
X-Proofpoint-ORIG-GUID: wk1AHasfFqQo4J5wMIpvxrCoNxtKYbQK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX5QaTPmv2FGGU
 44IFzhvs6I/XLCxE3anTJX04uB36pMRPVCAnxH/87439qskExPXUdOPvs0xQwZrWY8ptF/7TWY3
 MymKXa2YbVrYQbE1XXbdGo8kxRynM3c=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266f3d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=xmDQi4VeJV1Yj6r8B4kA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

A context bank can raise a fault before any domain has been attached to
it, for example if the bootloader left it enabled. The fault handler
passes ctx->domain to report_iommu_fault() unconditionally, which then
dereferences the NULL domain.

Only report the fault if a domain is attached, log it otherwise.

Fixes: 049541e178d5 ("iommu: qcom: wire up fault handler")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8e602732d9f1..a54765620d23 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -202,7 +202,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
 
-	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
+	if (!ctx->domain ||
+	    report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
 		dev_err_ratelimited(ctx->dev,
 				    "Unhandled context fault: fsr=0x%x, "
 				    "iova=0x%016llx, fsynr=0x%x, cb=%d\n",

-- 
2.47.3

