Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462923;
	b=dvzikUo50LJnTxIsC3mFE9CLeGLvm5xqDhe2JvptKVprupbmSw9zCViDm30sMTq/RP1Y
	 Lv7EglrNOKoJkbpIJMGRa2QQ4vH6lJc6QabLESd+ArqQqaK5Ks6/M5wQjpuAR6NZa/HEB
	 YHPNWD/XZv8NdBy1srEgobdSpsMmfEyAmQvVeD4RnwXsg1FcUvfkH7PeIKO9JL/1NDfDu
	 9GU2WxlCFRiv5XsttfVAxsofCnCqI4iXFw9rJdFu6hwuN/Ad5xVhGG8G3Kj7QNrS3VjSh
	 gpfGkBzRbs1OFVDWBqEJ11aFDFB4P5g8yuw7NQORvanNa08YlQJMyDYc62vYwZ2tAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=;
	b=t0rfpBkkj09LYGszersUW3GQ+V/qkUN3wXQrASxeJO8Jjym+hzb6KRFzDR/Lba3po6Wr
	 TFs2U/jp31vowmX303fgEq2SU03fGJhNkJEuDA3fmK1nhAyhRQ+CgXrfeKd4bHqcZEY3L
	 Xco4HXVAdyUWrMj6RC9h0xw9q/m9q8JvPgxnaB0RFXW1hkrFwl2Y/pPAFEYt0VXV7Gi9x
	 t6HyVcuavG8AvFoxxjeCID2gNzaJ5X6karqe4+RP9v8CGgl2XzK+REC3OQ8yn0Uha5AyV
	 V65p/tMvEyTQVpMBRq5G2Z91PaxTOXSHmIBf8zmY11IZ0oULEawOix6EGpu1M5/jN+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jfo5Wcsj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nbu0TtwA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9847A606A6BD
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9847A606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jfo5Wcsj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nbu0TtwA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6mgj3166700
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=; b=Jfo5WcsjZn2QRFBV
	L+L1YDmuuH5y6o8P8NHtzmWycOTxhZ8qv4E0WlcFrht85dABRPpAd33dPXkOBRF4
	Bpgn+YShIWXPalAhCkSmfmtky5yrbzy/riTbDPiPSIwFIcYDTi1pPcUsUfOpiD0N
	uJIcIi2+FiqaYPrpNO+2BO12aPptU4iqsg50HtzPs1wXRDWMyqiBZkKv0JibRVef
	0efOMwekIx1MLKMkpvVxTbNsTES4vROod5eGSAXKHLNdS2hxI6+5HahLIntRCFFd
	pyhMGlgAGEm+vs5x+JfO8tCjYSJ5NW3Tlh0MtddZ1OxAr0o5P53izzJ0/3bi3+QU
	dLE4vg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:21 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so19413385a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462921; x=1798067721; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=;
        b=Nbu0TtwAy8BdB3WoR6FaUiq5vd01vwbwlLK9JhdXqmI7XJhDu5kbUkdYpxpS+vUXzW
         12aiwfU6zrgEkSsOthE319fJ5b/ceskrpbvizZMUvohkJZTNf4t1KulpHiYASCeXVNxf
         mNzj1SR13EkFrUXyPJOP4SkebgY4bxCFb9S5MLaad4qHa/4RY0y3jLpF1Ux0g/Ajl3kS
         /0H9956b3VAGzibrz7ma0Cfvldslcn5bgwaZyR2fWnKamHgSe9WmB8u46U7Hus6/60Uy
         OB3gjoHbgdC89UkLlsiGrORjoeY0FCCjmNuriPfJfZOULcENicP9FKjbgP+RgEigrect
         sFoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462921; x=1798067721;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CHQDUw/r8vec1PNFxaDBJOTSSv2ZaAYIxnQWSA/+ZTc=;
        b=mWU/RfqHC2RDQVJitbXtGqVzB8UblUL/9rYRtTP5kxAgEFRZle1DJK/pxHhbB9TCYz
         jEyisetmkqGain5/0Uht101H62c6hSDI98y44F41aGfF2ugIz3KHOn8bIpJJ8rg6L2dv
         N7XqSxvHgMVjjBHSJXEQC8rSQjJ0EFWdPCH4hKwjkaBNmcyhjB+nNBsi3g+jXYHxnQTV
         oKD4dlhIwA2uDykurcHGxK+gdWd49jzR3yRy0kFNIt9gaB12/NCm5pFTh93+7AZscEE/
         44HUgF/X2skfT7n/RjHDPITGf4hI9xcVP1v7zsSP0WuY02aM9GXTxPAIEDsibgy07oR6
         RkDA==
X-Forwarded-Encrypted: i=1; AL+hErEt0FZk+XhRyqX81zifneaHDa6YLqmPf9oDVyHsg16xkzS/PHNRilTW8qVhdYnMt0Ms0O5QctvVCAANASua@vger.kernel.org
X-Gm-Message-State: AB4q+uEBngS0ueQoGq9nACduuc3Irfe7iwCECKWUzHaNgw4XPJHBZOBJ
	UNqp2l3ZWbRL3Sm09Afc2vKBWhNNIv9wK8feJh4P8KSV8K8rkPR7m0PovoesgHXv81xFzcQC8IC
	jn980iHCZiqDBsim9Yl6KOPBz45C56nYpHeaq5mE+L7PrqD3pU5RC3j03nnt/0oriQdHt
X-Gm-Gg: AZFdTZdC54kL87wDFnfxqfLHf+fxqTEdyNjyfpFC9Q5NtpvI12mxR55Gox4F3fCMGBF
	HVBXHcRuXNXihqA3bWQE2B5StVxeSIUB+aYtcmQdOh3xaj88P/FjH+ePEFarcNHNoMWNTGfM9d7
	H2Sue3I4/p4IaLFDB8j1W34OHm6qKPQi+H2PMc3ZKHNbOIAt8s6K1ayTf0F0kY3oE2TcNy7Grbc
	DJuXGO7lxzSkr6AMXHlHawDDfv1kkDypTpvWvwuUHPGnvRH/Z2VjWrF05yIEyjM3McDfNFJjqta
	Jm6kP7+9088uxl0bjatv2U3m6xndLHKTPqIxfyzL4rAd2gvViv8C7BUznpJ1OOnZPCv62iDVaOQ
	9qu0B0b+DwZq+PIdiGXYQk/2ODBf0eF/ZJ8GUn/0b8EoaHLTHChHu/CYGp5843spr+pw0RTySJw
	7TJZQUdFeRV8B+bFkxfUvSb9x9iqScmrOBR7TnHuf2OJ5OuJf0fW5xgZZV7JcI+EqB8pK4kXP3
X-Received: by 2002:a05:620a:1a07:b0:94c:a370:37db with SMTP id af79cd13be357-94d80814deemr670426985a.58.1797462920761;
        Wed, 16 Dec 2026 15:15:20 -0800 (PST)
X-Received: by 2002:a05:620a:1a07:b0:94c:a370:37db with SMTP id af79cd13be357-94d80814deemr670420885a.58.1797462920200;
        Wed, 16 Dec 2026 15:15:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:39 +0200
Subject: [PATCH 08/27] media: iris: restart firmware that stops answering
 session commands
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
Message-Id: <20261217-iris-gen1-fixes-v1-8-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1716;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jlQ76FVCRJxMDNMggelVNr02tyjJywLdl20vZtZUm2Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtluLAjZDuaQK+PDGDHexqM4PGimCCc1r6A2
 V8DUP/P8DyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZQAKCRCLPIo+Aiko
 1We9B/44Kf6GgP9Ps/RHeHy4L5GLo86vh76AqDIKx7cD5aL7zaBzSvxqZNqqGJ0K/FzAI/Qlqyd
 uJ+/SwVkIWY+6X68UyuONYvHTAnPthabrVso9l0D6iGq31EI/sJhMi4Q4Ee8Lzepc0HppIkgI1W
 +RwuQqjJmDZt9GK8/c1VkQW60odan27SDvfgQbqPrBdpWWhf8zt+LkB+U4Jo035zR7or3XWYioL
 K7tmMiZtplxjYN1uC5we4RScId4ZwmLuvPgIvRbmlPOWTtU/F1C9oTS9JCK8qp5iXiLIypR29Ge
 trDt/fgw078X9mSq1HLO0imP8gZKuUwtqMt4OAkLsHzqgz5v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: TEgx5Ymasvn5fWCuwkmL3ewEdFNq-K36
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXwSsZmPu0dw+F
 HdCV2jTdOwDx8nzMIPxEgNby7gH1vupiSkUG2fKmsQcfKMcP61YIpsh7pSFuHlQg5Y8sd1LBh7J
 28+OEC22R/wj1RYKE0BqxXDqtsUlWe1Z4j5vOgKtR8pibrF4HQD9pwWlepRrTbj9PNQG0WNM8av
 P6sF5ECbNPC/tUD8K7QDmaZ6QTKILiwuzvrDSWeWwPPkvBuqvEKsBWkCgTZn2chSTFi28fiIeCL
 9jFfFiNHZO/goXPCrXOXtwBpNqZG2WAnNiYehyJpGfZ96LB7EQv/Qh9lzRpE5vvG/W8dCZQU7T5
 188odxL1/88RzFkbQxZOIgDIpLC6eZ3kk6xmMsTqpL3R5drqHqSrKA5pGwf0d1WCn9EoiPtVPbf
 dMi2mPz+Mpl5MN1cCyAS5MC2ZBj5660D3bDVYQJJDKEFpmVSkMyFIWLowHybg2aM2roI1tCcgsm
 psgujNo6QjNNkFchVxw==
X-Proofpoint-GUID: TEgx5Ymasvn5fWCuwkmL3ewEdFNq-K36
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX370uoWsSkvjs
 q5FZNAAO8guVt4g1tqibXpZ+sgpEDIasaoItHWGmk8SACiAnPn4gk0f7AEUDN/K1kp6dW+dFA+c
 BeFiHui01jtIdOu1YolI/lEKxojtd08=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231b89 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=3fZqE2x3T4Pa8zdMdPwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Some streams deadlock the firmware without it reporting anything. On
QCM2290, HEVC conformance vector TILES_A_Cisco_2 hangs the VPP block on
every frame; the firmware resets the block each time, and after the last
frame it sits idle and never answers another command. With the core
idle, the watchdog does not fire and no system error arrives. The driver
only fails the waiting session with -ETIMEDOUT, so every later session
open fails until the next reboot.

Treat a session command timeout like a system error and restart the
firmware through the existing recovery work.

Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_utils.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_utils.c b/drivers/media/platform/qcom/iris/iris_utils.c
index 1096cc4b01c3..595e934a2078 100644
--- a/drivers/media/platform/qcom/iris/iris_utils.c
+++ b/drivers/media/platform/qcom/iris/iris_utils.c
@@ -78,7 +78,14 @@ int iris_wait_for_session_response(struct iris_inst *inst, bool is_flush)
 	ret = wait_for_completion_timeout(done, msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
 	mutex_lock(&inst->lock);
 	if (!ret) {
+		struct iris_core *core = inst->core;
+
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		if (core->state == IRIS_CORE_INIT) {
+			dev_err(core->dev, "firmware not responding, restarting it\n");
+			core->state = IRIS_CORE_ERROR;
+			schedule_delayed_work(&core->sys_error_handler, msecs_to_jiffies(10));
+		}
 		return -ETIMEDOUT;
 	}
 

-- 
2.47.3

