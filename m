Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341618;
	b=PUCQFMGWPvsdhQf7sjGmW7e08ZQ8KFEnkAymdqzOkvjlPOLamaLabxQhLuXLc3KbCkFu
	 CbqfuENFU/Xnu7dz1hdDENCRbmgnwzOwAmkG0oAxISG1Nyld2CqVG13pYVRpE/uFywDJ/
	 dfulzIgd74jLTEnJE5vhWdJBBA1ovjLUU83ZNm8jzWQw3Kn9uf4uAhlH2Gf7MFHrQ7hlx
	 Pe/dacqsXFYCKZD6CG057dzrVr0bxraDMexeyDff7ZFAy6Jn7clg1iR4BRq3o4ddiDgrv
	 uL37pzIu+/4RxYLVsKXuCw2E51Jc7Yptz8MWmY1vZi0mGKeRkcM+0yGGwipgeJh+Gsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
	b=1MRMe/KUgDeym3z0kXRGprq4G2pd7xXHTMmVZ3qQlAiMVBaC9lvHNc99jveRHH1EiNEM
	 sK05nXyRrE5tfyg/hath1LV3RMiQDYWAEpV+K9DcDZvLmqdowf2EC9kJSNa5XsD5w1Q6w
	 KK3OIGyEZ1AKNJ89YHSRzOv2JgSwCm9ETPVx81t+mSezo7hDg+grREQR/EmpRwBPobOSC
	 0loK86c96ttwfZcsCn5wGjc8PD/S69sl0DSzrGcZfy29FYyIBykNR90UPYyudw97a5o52
	 /BPn/gGy//WgoVZkm2ZVtA3VUNFlIxDrPwpXc0w21x2/4SrI9pQLRZIqJAuvy0EyZ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7fLHc+S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kps+CWRs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F88606A327
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F88606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7fLHc+S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kps+CWRs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Gpv2602952
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=; b=S7fLHc+SJdm2w8d4
	Hy/Q1BoA9d//XU90vOop/AnYg50HqA7GOT9fG3sQs8QGNIcO0uWGF60dV8NysaVq
	tYX+kBHgCxVC3NtGzOZg3djZNaIKAaFwaNpHrPDvwYLMXkdUmNtR6mpfb4r2r1Sb
	EQKWjZQb21mIwf350SWusiahsZtk5MY5NDK15exP4hX5EJQd0gA3w7yWQ7bMXhpY
	6/hTNUAQ3O8dZyjTgtaBB6EKvnuJ7X01rRenjkkNJAlxlBxOLxum+m4hRcKOeO25
	F27Cl6WDnukhZulKKiyXN3hFXQLrlYmAjiouU0ojFSR2S8UzTcb795yN8efRbTCq
	DVX4KA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1scs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:33:37 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3cce972adso1102644b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341616; x=1797946416; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
        b=kps+CWRsHp0Nzq4cU/hmzT+K5iVYViRGbQAJfuSr+NwxS+oygJ2asbdP8N2+csr/t9
         9AsUw0sKinRZow/dcSzpK/J5iBmDqHlm1RCE9LhV9QA7dkp95oIxHeQOyu1EGr/PiQpj
         kkSiiPM6o/tz0iemUUqW7CEJM6/rElK5cWAcv/dok4jd077cYN4aziZhJlK6BjbBSp5G
         13xVT4fT5G1dTm/Zos7kJh4ZbXaGs7ORy6TTSMe1a5I+VbX2X0T9Y9MheT2DTrzd8XSL
         5wfQEKe/GhVJNPJcPgX2HXiKJEYbQOfCQDbo8II7J229Gd4OC2BNhrACaIcEfOI6+9DE
         k+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341616; x=1797946416;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2hiFt4ikHMwc0X7K84EkX++fn1vS+tFgcnzUDMXhMM=;
        b=si6KIIXgdVdzIzHuNgjyIrgkQJCdce4r1dLT2ZtOnsS+ro/hkwszpDrbHavHVJ6cT7
         L1ZkyTIPtnVEKNJ2QwCxeWvP8P91vQ3s/OhgYd+4iDVM4F+61BC2ouatmkICW1Wmw98P
         +lgI7bv/iAXAC9yjSDaSXC1mlKlSpjqTEMSv86EoVKvBIoj7m/FclaNzHkotavgF8upZ
         Zq30lmLL8OsCjMKDLCpBhNgRCpbT3rw8PWWui4jDHweqQJ0nxMUvQD8NCgEQWKLSGnBq
         8uVwJnaEb7Dk15FuO1W0wxmPmtS0V1ZcBtlKfAnwOUAxOQalAevh1Vi7kVj0xS+Gcrl3
         kjWA==
X-Gm-Message-State: AB4q+uEwagMeOI2yYdVEY7FJINNF6Tl+SVW9NimaMRyM5mnD8WFPPgBM
	bAhpJGgoRBZ+UBpq6dsUUQDOvZ08v+DYUDxr3s8MlrzcmX/nie6yApjB3d8BFFTKS2r1Rsax/bH
	EUbNXa2T0gjnibMJf1ILk+5fFHl3EFh6qsPu5S9IU4pJiHg0luS8CyZosFOu5y/46dMEn
X-Gm-Gg: AZFdTZe6Cn4cxu8jtOGax1kCekMpM2rgMSI9npXW9EpwFo6HcTx9nPGP+7meuxszIwj
	2vcKaUo+hAZcuBayi+UOnWdn9rVUqJPlwrNurRVZI6Q3mqQ9B+7g64EMggjfkyvG9lyVglgqQtU
	5Nr64J+xOKTfmSHVkXZpbC1FcsvJvOCDgbJo3GE1Ld2fMmGsESFR8+98PyFhi3+f0+vYveMFQFh
	46CXFAOI/V11inAwEitKtEHzW5YCcmnp954bMyhO/V22rbtG2LMHGym+cvSleYhFHKGAYp0I20D
	bcY8O10J0/2r9zPEmxbdLeQtqNDQ18QixpTa9sobiFu7zI7kb8w5c/br+h8zYKf/kN3XPpkGMWT
	d47GTff8z38Exqe87HrTl9ye/WI6GHxbk95SfDDX2H6qhENzx0fNAmQAkWIVEJVNQr+qSwJRWUw
	==
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b8e9ff53c9mr7989354a91.32.1797341616175;
        Tue, 15 Dec 2026 05:33:36 -0800 (PST)
X-Received: by 2002:a17:90b:5583:b0:3b8:d7ee:8fbf with SMTP id 98e67ed59e1d1-3b8e9ff53c9mr7989318a91.32.1797341615732;
        Tue, 15 Dec 2026 05:33:35 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:35 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:32 +0530
Subject: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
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
Message-Id: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=2844;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=GYUoBSNWMtxc4Yzaz4HS0TLJJ07zvTth2s55ke5lT70=;
 b=G77IJqFLrrShWFyVQe83z6H7rDO38CQFW9IQLnMwRlNhdT47TaNdNID75xIL5U4NFO7WVwVJI
 G5MmkU3y7YXBtKtY/8TbC7vf8rY5+BvbSz1Fs9vUqRjh2EoD3DmMRWM
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2141b1 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=f3gVV5N0Pm5UnAVODiYA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX5q+ZI9zMftSX
 1L2BDoiKdmm4mXeLHJU7hRqDITrKeu2xIWWdsV/pvj69M8T6fPbRueph+OFJVwvt30FbJz5KgMn
 qnHBqQVvwGkmKBCFuif4jDEBf7tFp4DcPzKHISkDuTsyEEoLi9B6s1zSX/2iCLPowyahGM6te91
 5rmA4BisEQab+EYCVuu/vFodn52MMK4QpttCyGNLJzp2eNiM2yVmUoRm2OzwZlwkUVRRsAAGJ71
 yjXPODVAud4P3v1JymnVfyCtJwZ74K2A7yKixSw8tKqZ/9bO6X/SRJA/u8m4nv/49aLRIiEqlb5
 aR7K3U0DAwBySxqwnaDrZErto+YVS0Kn5cEzyp9K7LXdeoMuGdZ7nabsIBXenjHD3KMPTVB29XZ
 yyGwYd1dx5UZGgmRXL6/KZylY1hKoQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXyMycE6/b9VoM
 xzZHb7totOqKr2vgd0su66dMqzLh6SMyz/UP5hSE2EgrTd2u0lEFbgjce+U7EvMmWmTYsr9LWPf
 GFsRT12k/8Rn3QwtP0fYaGSNxfyDx1g=
X-Proofpoint-GUID: KY8zqJdmHfHX85HOofBH39ypCIRQS32F
X-Proofpoint-ORIG-GUID: KY8zqJdmHfHX85HOofBH39ypCIRQS32F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 adultscore=0 bulkscore=0
 spamscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150053

Add the A850 CLX domain table and the IFF/PCLX limits table to the
catalog. With the HFI plumbing in place, this enables the Current Limit
Extension (CLX) feature on Adreno 850.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c | 87 +++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
index a0cef9294c8d..12013311ef88 100644
--- a/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a8xx_catalog.c
@@ -1401,6 +1401,91 @@ static const struct adreno_reglist_pipe a850_dyn_pwrup_reglist_regs[] = {
 };
 DECLARE_ADRENO_REGLIST_PIPE_LIST(a850_dyn_pwrup_reglist);
 
+/* Gen8_11_1 (A850) CLX/PLX/IFF configuration, ported from KGSL */
+static const struct a6xx_hfi_clx_table_v2_cmd a850_clx_tbl = {
+	.version = (2 << 16) | 1,
+	.domain = {
+		/* GX DOMAIN */
+		{
+			.data = CLX_DATA(60, 5, 0, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+		/* MXG DOMAIN */
+		{
+			.data = CLX_DATA(30, 1, 1, 1),
+			.clxt = 0,
+			.clxh = 0,
+			.urg_mode = 1,
+			.lkg_en = 0,
+			.curr_budget = 100,
+		},
+	},
+};
+
+static struct a6xx_hfi_limits_tbl a850_limits_tbl[] = {
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0xC,
+			.mit_time = 5,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_IFF,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x12,
+			.mit_time = 2000,
+			.curr_limit = 5000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_GX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 1,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = 0,
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 30000,
+		},
+	},
+	{
+		.feature_id = GMU_MIT_PCLX,
+		.domain = GMU_MX_DOMAIN,
+		.feature_rev = 0,
+		.cfg = {
+			.enable = 0,
+			.msg_path = 0,
+			.lkg_en = 0,
+			.mode = BIT(1),
+			.sid = 0x8,
+			.mit_time = 3,
+			.curr_limit = 5000,
+		},
+	},
+};
+DECLARE_ADRENO_LIMITS_TABLE(a850_limits);
+
 static const struct adreno_info a8xx_gpus[] = {
 	{
 		.chip_ids = ADRENO_CHIP_IDS(0x44050001),
@@ -1732,6 +1817,8 @@ static const struct adreno_info a8xx_gpus[] = {
 			.gbif_cx = a850_gbif,
 			.max_slices = 3,
 			.gmu_chipid = 0x80b0100,
+			.clx_tbl = &a850_clx_tbl,
+			.limits_tbl = &a850_limits,
 			.thinmem_config = 14,
 			.bcms = (const struct a6xx_bcm[]) {
 				{ .name = "SH0", .buswidth = 32 },

-- 
2.55.0

