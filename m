Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462934;
	b=qGYL0ZTA8K+DEYqhZ/M6ffKFr3EqGcahsDVE6zHAz9dUhhBQNARTawV1e1XRUfs8KNeI
	 PleD9aTAeSkhIR6wAwe/TluiLuiUjAUpU1Xsoalgo1p2AZra/t89tOTFR5Ln3v0XuVsKo
	 uWML0NhXjpV0D9To7QNW1y8jsCb48/+D1YMSobMOjQMbRtftZYIrLprarjwPf4KA8TPi1
	 WBrc7TAkVb/gDfrgWUt+3uIwkFvPR0CgVQSFL4zgb75D1vegCVVinJDWgqRtaGbiqFT7J
	 rt61t+I1U49v2Hz01GEDSJZBnKkxyJHYc6b2q8UKIJVNvNENiwA6OMiQF2a/67scz+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6Q4L5tMdTi/WkTXIOfa+tRFmYKP3NQwKJYwfiVCrPrU=;
	b=JqqjUzoHHxHbS2ByyU6vdp5//qtB/h/XtO6QwQ6cUFVSTeBsPDVS90RgGeVTW3/VYs0j
	 ajywJ5HByvPR4EJNH96niOjYPN7jpqa6hfj/H+qxIT/PJpd0ZxeTTl37VxiB0WY6P4Bgv
	 LeWTmSMCZlcNgP7YoexsxaWDsJivKN4ltM80fU4+6XewrjfztQ0PO22orGXG18mP10kHt
	 BIa8nDe0IDOkIVLB/gQIv2UaHDi+NnmMCGdbIXk8ZJBZQtGLRBVGZgA8EMFIkbHINcdeN
	 +N/BeQ677zkEUpbUzNtHtcDfQH73D3OMf4DMwaZZE6MCF8HPXgAUfGU42BNdjtznJuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMemmetY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEx9cEcK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1EC60A2627
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1EC60A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMemmetY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEx9cEcK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gq22540272
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6Q4L5tMdTi/WkTXIOfa+tRFmYKP3NQwKJYwfiVCrPrU=; b=jMemmetYkIXHuA/W
	IzEEueMUok5+iojtCy6TYiPN3py6Klt4ggygJ26o1RaAYt9pHl/XKOD7xw64eaMN
	dGKwt6YpP8R6ffw8LsfEfShPKhlszZCwGm+fnSprloot9DO/Iw83kRQMyvcjfvrT
	Y8olzrq1bcE1k3kQZZPrWD2odJVA7CDXPjxMfETQJh+wX5DAPrWVNGt/BAP7nhb5
	5AjRTMDpCAaD0tbH6yeR6msrL48cQi/wFepRyeKxeRFaLfOQdTQaeccWi/ufwWpL
	CDSptuYNboXD3ZwWoRqtJiXQwdKq9JMR6n6LOWxM3XWpSY3CiKQb6lJ8lxfAxrSl
	cCPzig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25dx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:33 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2005ce21so32253785a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462932; x=1798067732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Q4L5tMdTi/WkTXIOfa+tRFmYKP3NQwKJYwfiVCrPrU=;
        b=GEx9cEcKL+uMBMfAPWOZoHP8bT3L5hAxybZ3WbTRhzARO9bLCOX9jGd1VBIAYpBgHk
         uaP/jXjOrsDUzT9OTfuOrmvGlCvKfHBpEYvvuBOvolUkEeyntcYzh84Ybtt4DgWSUP9Y
         lhp0oSyGUEu/5EqDk/3nXUP3zNpGes3Nbj9O1n4tpAdBMUhYDxPomDlSoRvCB4qXsgF0
         1Xk4dsCb0Klwk9G0C/dR8kWu+NZrbCKhVGeUDPgsWtuj7qj6dceju3VVp9eTkIBNM9/V
         GpVS6mRNbmj2TTXMGhi89RHWpPq2Ikv+nHHjKq4FEuGde7Rs5qmhnN0bUJe0Krypv+Bj
         EpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462932; x=1798067732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Q4L5tMdTi/WkTXIOfa+tRFmYKP3NQwKJYwfiVCrPrU=;
        b=xL3bhmChgMk0hQHax4YVLuXpLBR+DHmWcTxYExRcPPhMzVKupDORqemJJb3lL92V3d
         IJqPmzf+lxKnlYCJVnXF4oG+ETaMqkM9OYKW8DiFCQwaPUcN2Y7LsF3E3ZsPwZjdewT/
         7tyrw537JYFwQqlU2Eta2o2Pe9V+rQlFeQegdclUdFi4Cspre+ndDriaojR4SxWZAGG9
         uS9Fl/o7zpy9kgl5B4D7HHvfWndsWHMRCk6s5gXPoQQ7Zc/EVhNVM7fUG9Fcd89dp9es
         3JwKdGBfry6P14cSO8IZay3GC9Ejyslyy4XbWbVboLZfHLAAHcF+AR459GvJYqhsfVod
         7lgg==
X-Forwarded-Encrypted: i=1; AL+hErEK2toFHDzd+4G/z6DkkhqV8yg64orJTy7OlPorODRSfXRiJUW5vTa8nO+uYSc8LCFSwa2j3uXVdMa2GQ2D@vger.kernel.org
X-Gm-Message-State: AB4q+uHSVpL6LJjwhTabPSF0IyM1TFTJVI/aV7K/EK0E1jSZIHuK99HU
	BAdvFa27IpcNVZjUG+6l7voDCX7dfe8CBjS9LXQJyHRInZaInJqKpmXeFLRvGg3zRBml1KT5/2Q
	0cmuMTZ9lAAQcZ7zL2i9i+rcCTXQaB7gJFHiTR1k/2ayb5eK8yVYi3BewEucBboL1K+RO
X-Gm-Gg: AZFdTZctH7Kgn5jpj7zZm9ado2IkN/jAOdIRGFcWuqehl6Zw5c05TS9fiVTvJgO+vCM
	BZQd2AN1v4fUCxs4HnME14cIMScsnQxmO/wunEepUvKhy6g4/pwdZXIjUmjO9JaDAlsdSLTSdHn
	3gglZvXj5XvWycdaUQYtJWWSEPN5mXB1tUPyN6EZPAYS5MyPG0Bo2cDctHgkmP1wNyfsqHZDidH
	QJZQ+ebG9gefexG3P6EYO+c4QcaEXGtQ+63aG/0+LhYLAEF2LgE8Xci+MxOqlf54k8qsy0PLHEW
	FZ7s/DFwinvBULI4ockNntCp8/X7P6kME5t15WhT9piWVkh168OwrNcFTytFr9czffJXAFBX/rO
	pJ2fcNOo3ySJD74iI8/BWOubUgf46y18zzsD0yugZZwBCgMkxPwAvOUUbF71DsAVgFeT5DF26s7
	eQBogpsSnOuxfuhMOCPj1MmOtPixzOvvpXrNIoFZLR1U4GzvOPQtlCQR40h+5szBvadJrOh7fU
X-Received: by 2002:a05:620a:40c7:b0:949:68b6:db42 with SMTP id af79cd13be357-94d485aaab6mr796923885a.23.1797462932011;
        Wed, 16 Dec 2026 15:15:32 -0800 (PST)
X-Received: by 2002:a05:620a:40c7:b0:949:68b6:db42 with SMTP id af79cd13be357-94d485aaab6mr796918485a.23.1797462931489;
        Wed, 16 Dec 2026 15:15:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:44 +0200
Subject: [PATCH 13/27] media: iris: refuse decoder and encoder commands
 after a session error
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
Message-Id: <20261217-iris-gen1-fixes-v1-13-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1811;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=S3PCA6svVRBAm8aJd4ZTGHr5vN3myHsC+kLF1P+dmMQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtqpTF8DtX3dVCgmyfCYFw1+JlaGmy2KaaFz
 N87nJtCHdeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbagAKCRCLPIo+Aiko
 1c/ACACAAtQV7gvFpsPYrm+Mfy44HS9sXjrlrJ5iVRZyvNMJou42SB1+7w21ZqxmOG7F5sRzu9U
 0Q+D99QZOYJVx3//mXA5QjamJL4l0nIwPx1AqW2+9WMA9vfNxDPdXt2eQ4WUzn7yo0OkRioeth7
 Oy1ndcbVcNB7fT4R92hX3YpZNZgJgqW/FMexO0e8yQzxEMFDqlLRWcAoP0Z1Q2ReOOULOkiPNxa
 hVnkj5b6LUOAS3UddZC3qbTIjjpvwHux5qOGviMRsL+zn4EmcnrpNRCxhLEpJh/NWIxPGg4G/xG
 bKoVJ/m7JQXN8ywY4nv5UqDbV5agvg28Yxb01aZUimCSPEuc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4BmC64GrIadT
 G2eEvgvMAmwDF4o3NauQeu+voirilSDB3+4eky4uyJ4mUV/1C6YoE91XZKvZ4VXcpwUD/mJZpT7
 NbIYsvO8+wvW7qULZOuCJoPP9/zhndNlS0AWRwj1YDp1ORIONMFMz4NRgOYvGFnL7xwJ7qMDNL7
 On1eA77sNQyr5BR3asBCUZjm90Y2TgG31Mdo9O6v7yGrig0DCRJhEVMhKGLU9leXSgqBqT2peWE
 JEV9icSGOTxQy9SKpC48arEBNiDDrKoft9BFMpRXRKTt+gHzo1qdNcS3+cgSubSMSXKfxu1Subk
 A8Ce1esr+5T4eMcs6VGSN3EwlXVI057S77L4RjZBQMfphjtfbf5B6eJ+3vsBRohF81KT5Ce34rd
 BAWmIMKNEoR2d/Eg7nPR6e2+H1c7ek9aFoIIaHp03JzRXSawGJH6EqrqaYdLukfOoKuH9rXbikw
 U0rQ64RBqHpAu6VDU2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9QGpRFc7qzv+
 T9EYWptJ9osE5cvm4qEXPR2CgYehzNq5kW+N+XL3ogGOFpuRscJj0JPGW2YoZ1NJvOLJ38TYc1T
 vqsivY3UgJVa02BIKF6cK6GYmEmLP+I=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b95 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=dAobwsFCaUZEYKZ_9yoA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: EDOZpZwgjx5ZSTZdc_EJUUw04_AAT6ep
X-Proofpoint-GUID: EDOZpZwgjx5ZSTZdc_EJUUw04_AAT6ep
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When stopping a stream fails, iris_kill_session() closes the firmware
session and moves the instance to the error state. Closing a Gen2 session
frees its command packet buffer, but the source queue is still streaming,
so iris_allow_cmd() keeps accepting V4L2_DEC_CMD_STOP. The drain command
it sends then builds a packet in the freed buffer:

  Unable to handle kernel NULL pointer dereference at virtual address 000000000000000c
  Call trace:
   iris_hfi_gen2_packet_session_command+0x34/0x64 (P)
   iris_hfi_gen2_session_drain+0x60/0xc0
   iris_vdec_stop_cmd+0x24/0x50
   iris_dec_cmd+0x8c/0xec

FFmpeg hits this on SC7280 with the Gen2 firmware after the firmware
crashes in the VP9 suite of fluster.

The buffer callbacks already refuse an instance in the error state with
-EBUSY; do the same for the decoder and encoder commands.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_state.c b/drivers/media/platform/qcom/iris/iris_state.c
index d768ac5eba02..1ebbc7c50ec0 100644
--- a/drivers/media/platform/qcom/iris/iris_state.c
+++ b/drivers/media/platform/qcom/iris/iris_state.c
@@ -263,6 +263,9 @@ bool iris_allow_cmd(struct iris_inst *inst, u32 cmd)
 	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
+	if (inst->state == IRIS_INST_ERROR)
+		return false;
+
 	if (cmd == V4L2_DEC_CMD_START || cmd == V4L2_ENC_CMD_START) {
 		if (inst->capture_setup_pending &&
 		    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)

-- 
2.47.3

