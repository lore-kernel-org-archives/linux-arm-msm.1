Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965800;
	b=W9sT3rSkOTFV3M8hutApQQzmPC5e7rP/K0ScG/cLPmvanHmrmr1QD9vwY4bLPdGn6xtp
	 y0MQGHnewluCxIEFKlNx8wdmOCu3WcwQLnNfK6SJ08LeNeroaRaIx4LnFw197NsPpg8lP
	 O+ina3P8g8t95ntOAtHDlY3rQWwRUceXf9uCr3kc8ldtt+WekoGqsn0SVYIoh1878M+t0
	 tbBtoBMgKWrj54EMpSb75ef+aDBy7But5yUMw98wnuUrEnms9eIFlWhqtDtIenFxBdYfb
	 9WAg1NWNy2L6CCp2J90W/RpQ3ulZ9O+RDJzhXX3cbVNVvkBFOWc9qQbE6/ZsHKMrSDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zF4BTPGtDwtlAjjywWWgnfvzrJ19Puk9r1nt42nssjg=;
	b=jOQosAxlvj+DHzRVmeLeBJf/pRrCD4vxpjo9qB5yTDlsRLi68UmKc/oKA46Rfixd1Mxb
	 ldlla7E4VdLtHZH8uwsn03ZeK4A7rcl8FT0RF/mEddsZ7I3sT8GQFBFeEa4lOxkypbxy6
	 fOD+3dYnh9Be96vwm3f7Eeb4i/T7olCwAU66lBtFfB9JPz9qr0Dq5HO+2PmakwZotU/Hh
	 uNcegpBfLortDJ7HULzLb7GKkWA3aq92xXbpNOrGDahZop3Ub/5vb/+cDEhhx//zMb3r/
	 2tu/tEJdbqDqU9JrkrOUypC6SUHPYi+O7PgEeDhICNKHazzUmhUOt7FN2LBq9QxvLUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dS5FotT6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQu8Nh0t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D0B606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dS5FotT6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OQu8Nh0t
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uTvw2975655
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=zF4BTPGtDwtlAjjywWWgnfvzrJ19Puk9r1n
	t42nssjg=; b=dS5FotT6m9yo9WN15oMJXeP3lB3feGDpaNupKpule1l+edpFjLy
	DQ26MFHU4VeY0mKwPAEs+Ru7XNge1v9jDZC5NudjtvEMUqiXyP4/CRdliYq3nQho
	+8Z5xIzUl26OBy2sGRsvrBhgcaVrORIOv63F0Zzbz7KZIbODgzZFs1tzAdrtS9ux
	ggB0Kkfdc59MSwXVkXgayEbfQYsUMI5KOPlSNcBlxncsZkZKg3Wx6YRwnNvvzXQ6
	gBrtUguUB9UUC7cOBLhqIWTOXCwmtlmib2pjBOLVtduX4q0h86JAAuqrEDchzOtl
	d1CSTxUKENMQ2iRexLe7Wmj0BC3gC2RJHtw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd9q4m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:09:58 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso247261a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 21:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796965797; x=1797570597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zF4BTPGtDwtlAjjywWWgnfvzrJ19Puk9r1nt42nssjg=;
        b=OQu8Nh0tE0gH1SSqeF92sundI2zdKLLCbSjsT7vTxDxJi+g6q/caoVAxLu8nMW78qa
         ZLXjfSH+nI17vWQkn6aKleJIUatTxOfQoYFOo9j3O3VazmwtYvKssGTyzXxJOCSLnxVc
         jKjT99EXhD5rXvx2KgET3X3MEvMpquCSKhnel7LbgVE5zd7vpeXCHFnKJZjOn5mGRoKw
         oDcmwq8k84usrP5UPEHSPYoCaqG0/nDQVoWsP0Aqe+24mAnuA2J+6P23R3QzVqBMhwJO
         ROXw2vR2vWCGiN0e2cRiDYJ0NMa1DDTSHRxLwwDwuuHL6SXrug4Ox1ws2/93/ZkrH71Q
         9G2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965797; x=1797570597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zF4BTPGtDwtlAjjywWWgnfvzrJ19Puk9r1nt42nssjg=;
        b=ZYb9jANiLxPg3IjCxR9URtVMKHbvMY0cOLBhNn6EAjdjPi9Qj0W6f2xhE/kMJYy2V4
         H0EcYKELOVhkYAIX+DGH0WCCZF8zsBhDoSGjB3dQi+CGb84js1fnglLauXbQYBf4Vovx
         ZZezZZuSyGZ+l1Sh+paMvGh1NQpCjxLXb6bNn5CVnmQvjJj2q1tIjc0eM5cAqVIt3kbz
         1i1H9HujetAX8aPMCg9fzxST0H9SJ6OFcrWY9Ybcl6k/6lFWH2N8K2YrsBTp0wde1lUH
         lqOtZ+NrqBcGcXTCCwCC/j5JeG6TwM8Qsy2bBm0LXIccID6RRrOc8sLkA/U0ctSmWptT
         oYjw==
X-Forwarded-Encrypted: i=1; AL+hErFVkxqGd0yygCJoG3TCQeoT7t1VFOemHLrAQFub+tuilRl1ECawn6aiT3mvp19WTNCb38CXgs/JegCx1IGu@vger.kernel.org
X-Gm-Message-State: AB4q+uF9q2WMGbzWaoS75HcsrnQBz08hGSlRAR6ZBaD0GdrlGg3z17A5
	dhLVCqljuWAtYiqZMM4hF00ErV2JQE5tD0icyXsAWTME97htutN2/qxzWPC0RZIwZXoxH3+nWtJ
	e6SmX47zaLrRbc9oeSUpQ5pdl61XPNCOXTSFNF/I88VqLdsTSJIaOECi7vdxR2IfDYkZ/
X-Gm-Gg: AZFdTZei0XXCaCYpAPVUjv3BMCC89IEKPUDPf391GW7+f933Pj6NVqcn0i3qKddLFgx
	sk/W4dXu8+TFfuzdlfOarUhVocRp65bMb7h7n76AtQLocAhPozbvpaQwr5srVGsdyi8X0Jp5Zia
	x27t/kQdNtIuw21aDR00w32oZ4Jri2z6jClCU1RrYEFpYaBaH35y/kxtCTN99oImiVLMqJ3mjfQ
	d6yaeECgECtGudLV+09zKsshSNsEkw/N31A9MmgCGYEqjQF6Ep/Oac/SWx2fNURx4rRD485bDaH
	k+9qEHXk1zdSa/V2+0EvOBBRG0TYSo2ZvKiUMt3jLXyvIu8vFjEjn4D76LR89mcIw4byEw9M9Fs
	L/AEg4+640hsqZ8WRJWhE64F4i/U3BDHsfrnZBqJ+IJ3GkT6hyp335fa6ixKcnD3gy/u15MNmNe
	ABdiRJ6gZZ/UB2fj7UJb9k4FpWbo1A0GctLB9HpA==
X-Received: by 2002:a17:90b:548c:b0:3b5:35eb:5ea2 with SMTP id 98e67ed59e1d1-3b8ba01d7d0mr1044997a91.0.1796965797229;
        Thu, 10 Dec 2026 21:09:57 -0800 (PST)
X-Received: by 2002:a17:90b:548c:b0:3b5:35eb:5ea2 with SMTP id 98e67ed59e1d1-3b8ba01d7d0mr1044984a91.0.1796965796766;
        Thu, 10 Dec 2026 21:09:56 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm1403148a91.16.2026.12.10.21.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:09:56 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: quic_akdwived@quicinc.com, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom_q6v5_mss: Don't disable a regulator that failed to enable
Date: Thu, 10 Dec 2026 21:09:49 -0800
Message-Id: <20261211050949.4071861-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-GUID: 5BVMna_c8-KazrR9xTegFSL1EDE7-w12
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b85a6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=_5xdx0ag6yqpGd1UeuoA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 5BVMna_c8-KazrR9xTegFSL1EDE7-w12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMCBTYWx0ZWRfXyDTtLIotCEL1
 pl/MHL305io3k51TBjcg7Qc+VYHJ1SiqPRk1Pp+yQB6Bz7HZqzfgmc97sJKGpWk9afDq4v6ux3/
 DAhAdhnwDblaFEY6L56iu2ARkSp6f8a6h5mB+KKYqVGYJfvu9bEo9dW1x9jRAt9IvNsW6hCaZKw
 8DOw+SqjdHspUYnzOSa4EFUutluM7MNOA7CmzwnUYJrvv7NscBztsjE8k5/XiZplu0LJl6acKGN
 84ASBOzUshnwu6YN9U67aLtVP464Gh3+BmVBh/11Da9/yydbgGosy7x6eChutOGLle36X3huj4k
 /0eZ9BPi1RpXrUleERSxvt5DYgWJzfRkqZ1hswPOYafjO/9BBARp+lvG1HKGj9dh2NULSsGmjHP
 9adwFsH32aMRitI7rzN420i5yD79UobjVQM/KqCJWJSo5bx7+b5ux6Hvr/jIXlT8ulXtG4r893c
 NiTSDRtm426jKtUizgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMCBTYWx0ZWRfXyUzFUDe+HNkf
 LOj5dygrdB14lf9hKlflKNmv+oRb9QzkKRhzyozWkhcC/w7bWgiOPEmGoj0oUHp54H+XUluml3g
 +ApolRlgAW8JJPcZxmZP5kspLgeB2gU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110020

When q6v5_regulator_enable() fails at index i, the error path starts its
unwind at i and calls regulator_disable() on regs[i], which was never
enabled (the failure happened in set_voltage, set_load or enable
itself). This triggers an unbalanced disable warning and can drop a
reference that another consumer of the supply holds.

Start the unwind at the previous entry so only regulators that were
actually enabled are disabled.

Fixes: 19f902b53b47 ("remoteproc: qcom: Initialize and enable proxy and active regulators.")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
changes in v2:
- Removed the comment
---
 drivers/remoteproc/qcom_q6v5_mss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index dd052a62b858..265702911254 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -336,7 +336,7 @@ static int q6v5_regulator_enable(struct q6v5 *qproc,
 
 	return 0;
 err:
-	for (; i >= 0; i--) {
+	for (i--; i >= 0; i--) {
 		if (regs[i].uV > 0)
 			regulator_set_voltage(regs[i].reg, 0, INT_MAX);
 
-- 
2.34.1

