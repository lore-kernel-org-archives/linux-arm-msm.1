Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985107;
	b=MUh/liQJlPQmm21qKTWu0w1zZgtZvkX1eb4sC3bXOmKHIQ2Uy08J5UCJ/GGZBj1ezz2t
	 IYE2mzzsGpoO1jK3ETgLmNPYPFGD5SamU+gq4bwWd+FCKspDvJKhV7FlIK0cXtsfgXmk5
	 q3URGW1FwOX468qrq2Y3yyJxHTbbNWzz0mxs0QxhRDJwqw9OLUbnXg5HvYip5W9f0QZs2
	 t2gspZqqSEFJxJ+e45gjZlLUV2oMF6xcV1V3vyz8hkvP0x1uM2FBejB8U9UCMxvg0t3xJ
	 r34pZhyg5IOPx5vYNqXow5ZCyLl7F/POCMJ9LlIrDmga8rCokt3U3zusyhZmQICTzIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
	b=HMCUlqySZiAuHzEHGsGmzDK2jCeUshPZOaM2UsmMAk/ewP7fYNY46KnSKcOnO1PGovQw
	 ZH4QYj9YxKR4y+jA6Jzkwxzm1/PclAVANtxxTr4Fg2bYNnsjmGKS7swTYk2fGDw3yrfWH
	 yt2Scj0qXOLZyecs/gkb48li7f0A8cHhXaaHbeTlMJh5CbYu0lcJO+sMzu0ERg3YoJnZl
	 Zb5Wkb3Nt+o7YzBF8u6v6fdk495d7sJYiI4WCmI5zV/zkCiqcJg9ayeWdpbDJAFNfAJSo
	 oiUkxBrTLg5X2Okv4SJcGC4Mzvd4xy7O2qEQsbSnIOPFFBXPWeoqY4F9VR7+nAMc2Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ONV/Co90";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR5esmFc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FD3606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FD3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ONV/Co90;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XR5esmFc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaJ8G608086
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=; b=ONV/Co90iRdatPTl
	TGhG1jCngy9PtFgLbV49itcPfL6YXtkwsFR6IgZ5PI4Cjma5tp0JTOMtE6d1jYvU
	s7ORv2fiD55TaFJcYWyoCgDaJGk1a2aSZN90qjyoS4WY7iycelbb/6nWC55LBKfe
	ulONF6Bp79ktZn04fsgG4o3LdXc0HSLPWZZ9YjYOQXxwDkCO/YbqFcwv9ziSuA9r
	1iysA1l1ptX+o6DWqmtGaCANALLcCIpotB/LNSq6n/T6b335kahHp27ZkypTWoPw
	EHwMeYCRU/4J2tdqiiyjLewK7TI0tNFp4NfeP75825xsXoUd28jEjJIOi3nz5qQo
	mwf6Tw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwac98tf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:26 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9534bc86563so232881185a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985105; x=1798589905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=XR5esmFcOOKTHMXG8sn3z3hGekX/doT8bbRCPqUoFULB5ErHjM3uScElKpJOXmVGFk
         hjSv2V334f16mtvRoe9h7PE8CVDUKSwqi9QshKozPz0um597f2RpH52jbtx+Rq3ThNjF
         4W4fpNOPN2LQPMXdSOiNKcbsqGn9aekl5bXyAcuDm6KflDnjBHcb+LRlDwMM3y91AZC2
         J5qC5SIn8oISIbsj9bmj79wSLIbZB6RfdIkK3EJ1lXwNstK0L8U5x2Zowli9hKZ0LVju
         CaO6XbwYoSo+cH+teIjvjsdIy9AllSsCO2zssHqjNq0a05r/OzGAHuxGwMNvUSktEOo+
         WpsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985105; x=1798589905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VGBwcihm64kGzHa3tLdBiCWf4sPcP2VVZNLqejGFnBI=;
        b=AQqMrmH3WNuh79m5yboY7KD/AX4ElzpnGcYH5jNoyDyoYm/vkARyzROPI1VbDqa4/2
         ouS7GhtDTW+++ia2lVKBQzhuncGdwHEOQQokjm3nFxv9AWPbcYfX40l9Cg6LeCOhd4xg
         BiMKHnb1anKbvwBcbWQImrWR7I7kZ1eKa1Ue6iGirYvciM52xGSfFUC+czZNisUdD0Zk
         kawHm9tVR00LPtEw2bkX6wIA+vU5mkOk8VvbWNYUXe2YOxGH/1UF1L/L0BEfOxMAq8Fr
         cgHGcgPMqUANJ3DorlCTRHTZm1UEKHRJtrDaBuHR73FvRwt9tj+b+aby1eS6PdVxPR/h
         D8Cg==
X-Forwarded-Encrypted: i=1; AL+hErHO34+1M+9we1wL4GxqfD22pwb6OacFFrJPNqPSDs1zJf243jQp5heTu+N83JjIFOVC2CyGHyMBLek1ly02@vger.kernel.org
X-Gm-Message-State: AB4q+uEWdPtYeU7uuuSiTatGWGQ6oWMfvwtDtoGYIZt1lFfBs25rRMO8
	u6zRt31latTABwJvXl+zJUIF4WhLFsla+hPGEcitx4XFHdOGjrOrbO2ldY9vHych9HvjmLojXA/
	lbE80YHPkPIZEOuyFm6mk89wPSbcav373pEI66rYnlb9g6gb7RvkI/qQqkYTcJ6MTedv7
X-Gm-Gg: AZFdTZd86Q8shpsiBWfUrEsqFZJAoCoC+CnCZ/DfPUQ37hml4bnji0/MrNN35hVKrjG
	uO4ZItsa4OK2EVU6+lMv1i986g37921qhIrM7wO4PBnXmpRztK1jtiS4Xu9LratK7D+6920S80h
	No5FkiTQmvbEZjAhhYa7EVfV0MxFwTT6GQ9rZFGdRt6/lIpb+fsyoeA6fMJscl4g0r0oXNpL9hf
	3V7ca8Lz1aCu4qQ5VwcA7HXfMQ+0NJNjx8UJKMtPETdkRyL9Nxk0KMPl+43FhZ+CTvmOOD6zzVo
	YrgaHGa5AA0ft5JUwDvK2G3B1QLcIzpslOgrL2+oY6bYairngydBLn7e3NZLsSHMJEXaPl9Kj4k
	R4awoVpkFfX+hDGGbK7eMx1uRO+i16dOKeRoHZ2QQmcCOkcjz1DBZoCYC1+fr1wA6/iiH3IrXjd
	gnFE7tGW8jnwWtCzIh+QmL2wKpImfe3UrOQ/5Mu1bj4CxY3EUTda/DPT6DNO3gauJP1eTHvR3j
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516819585a.83.1797985105426;
        Tue, 22 Dec 2026 16:18:25 -0800 (PST)
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr516813985a.83.1797985104981;
        Tue, 22 Dec 2026 16:18:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:22 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:12 +0200
Subject: [PATCH v3 18/19] clk: qcom: mmcc-msm8974: power cycle the Oxili GX
 GDSC at probe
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-18-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GqwDD/KS3JisOJyGf0Y19YuwHEK2IFbdjSXxXpx407g=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2MNsL/p8NXQ+83ltNWNEucjt15Unu2YvM9t3cvYbza
 /Mi9i33OhmNWRgYuRhkxRRZfApapsZsSg77sGNqPcwgViaQKQxcnAIwEbkz7P8L+eKYDCX9cvJa
 ZGIeJRjxLVhw7djSUrEeb6uSIw2ODkdWe35pdpUt9rv0VubTuQ/fI0SOr3Q6oj+PbYm0Gpczl4T
 XfykGJ8HXh34ylkvdcZnmyT5XqJ6/ILt/U7Tj8xnnHx6ZUHVUwNXsDXdU1dbFGc3K0RLqz8Iu6f
 Gv7Zr7kKOO3X1/fo6ztGp0SSrPpFkbCuZIHNXcKWm0ef3Jw5FCeaaFmh7ZzzoUa+oeK4XUiFkc2
 PLFpEJ8nu7bDsVj829qajWxbasX1nwuf1f3XFaKXnXVWllH7QMCql8Z9Jhv7VXpZEzTbXgV/u0T
 7zozx1/Jjy/0RF5U3WI02SBViH3T599Widv5UzwaOH4CAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: zMFc_pyoGD2CaWxbNOqcUWor8S-4QnnO
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b1352 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=5sZhapnqkJNf6wfi_7gA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXyua26yNI3xSC
 YimeW1GurORzYLylOQ5ffijyuY5fM23qRkwxtgFL24bd93EFD+7EVGslubhhiLgHDKJz9Srav1z
 bF2D/RBY6gz1Xcispa7FYo/HCkEOodCSrKIcOnjcTERIMh8p1aOnhp77B2lT5HuynOZjuk0IZsx
 v5+dIJrAFEbW/cKXYtwMYdoOaZjqq5HhMBdPCQAwA/XOBVeXFeo2aCp9sXk9XXMzhiQmzRGLX9p
 6Uh1JSuiFsB0u5FwSMfdupS11FWBEV24I+jNKF+1ZSJyR2S0sHZnmQQjc18a1aGkSspyPUMFohF
 lPIB3QeBdVkCm8UWUjdXnu2+QNFJ9uZuGe0HMqeeZXLIvwGh9LuVgkuohDxBpXJrmhUWTt9PlBx
 Lc7AIFE3JPuFkw/VMG9I9z1FagOPwOK0LMAULT66Cgj7e6ad/s7pchMls2IkmfE683Py3nHCJOU
 hG0dr++LoJxeXG9NFiA==
X-Proofpoint-ORIG-GUID: zMFc_pyoGD2CaWxbNOqcUWor8S-4QnnO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX9HHkBXVIZHiR
 JZwV9C46Spt2/HXJ4qkwcgsSoNlQplm2lJuJRqmD4HH8w5vf4MB8y760aePDv6unpskP2JPPr2T
 Hgv9+D/QFgKkIBy9hd76+GdkI+olS4o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

On msm8974 the GPU never initialises: the first hw_init already times
out waiting for the ringbuffer to drain ("rptr/wptr = F8/12") and fails
with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
fail the same way.

The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
off. The core does not run from that state; it needs GX to have been
collapsed once. Downstream gets this as a side effect: KGSL drops both
rails at the end of its one-time init, before the first real start.
Upstream used to get it from genpd powering off unused domains at late
init, but since that was deferred to ->sync_state(), genpd keeps GX on,
and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.

Collapse OXILICX and GX at probe, before the GDSCs are registered, so
that the first GPU power-up starts from a power-collapsed GX. Clear the
hardware control and software override bits on the way, as gdsc_init()
does, and leave GX on if OXILICX fails to collapse, as genpd refuses to
add a powered-on subdomain to a powered-off parent. MSM8226 has no GX
GDSC and is left alone.

The firmware also leaves memory and periphery retention forced on in the
GX core clock (0x4028 reads 0x80006ff0), so the memories keep their
contents over this collapse. That does not matter here, the GPU
initialises after it, and gdsc_init() clears the retention bits right
after, as GX is then off.

Fixes: 0e789b491ba0 ("pmdomain: core: Leave powered-on genpds on until sync_state")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..8dc2d5ab7564 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,28 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_OVERRIDE	BIT(2)
+#define GDSC_HW_CONTROL		BIT(1)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static int mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				      struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr,
+			   GDSC_SW_OVERRIDE | GDSC_HW_CONTROL | GDSC_SW_COLLAPSE,
+			   GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+
+	return ret;
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2785,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		if (!mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc))
+			mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}

-- 
2.47.3

