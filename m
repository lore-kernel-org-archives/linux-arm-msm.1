Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593234;
	b=KL8HceK9EDa/39l1V2cY2yxOFZ+yVfI57EvzGihIjVTqs+SMDaE2mBvawdd5O4hKtrWF
	 ttgcBLlOCVtnEFv0Ndl2w760HnyBGbsDbe3S41bXO2qmt8TCDIdH9j1e+8V4uXKU9kX5x
	 RkM0oeHqL3pOiguwE18nqK38aBMUu+b+Ly81lTFsVPG0gB0r806jWxgZOiv7zKbTOP4XA
	 3UUK+bG8xiuU7y+owIZ+npXltpK6GcbPdSx00gTikbM1PowH0dU08qLw1z3eM0O0/DCzJ
	 vy8ABahMTIaPCVCUZ8tFEXuqScC8oONyq8Wg5sUP6T4cnmyC+Iq9eWxAZJt/MTwIt1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=;
	b=OS9Yv0hEMqLN1fKxHTYQtViHfimHdxufIIBaP23RcfmVio12oFjSzSfwAlbaQSfJ2Iq2
	 50yUa4rRxccmqpbt/CCuX8fBQyXpDpaxpcET+idD2XkTcz5rcHsRojHX5JylWXCfufc71
	 yQS8kqlACqa55A/Hq43H/Zk34HqKhbXL0fAFtQLRf89E8Uzn3jOPjW4ARu8Q0Pf75shfr
	 yBZO0C8m3Sqi/DVfvQXXvLa+u9mfBDVWm82K3YLd+NruWevfxuIkQPcqTs6v7wHHUPeAa
	 oKAImtGm7DJKJcN6z5KZJJWRmuztWkvRaTio79Km0wxPrleulgu8Nf74PwstM5e+dZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmdhqISE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Up0bAKBE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EA4606A689
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7EA4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmdhqISE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Up0bAKBE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7GK479544
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=; b=NmdhqISEqWW6aWD1
	A3WZ92Y2UZ8UtqWTBUZVEiPXKSnfhFDd5xgNiVo46lZT6tTuuCd3rS0LNiWnSuvg
	wnsV2Y/4u0tCIPh/AA4JkpylQoCxzlAh/VBt5sMFMt2g4CzcWdmtqsKBBRkemz5h
	8eQTJiM8ZenDeNA/EVTPEt9sCutoukUfWjf/zQWgpE3xQeTSqvxFtmSl/0wh0k2l
	9Ahl6DbDqFGwYy7eEIMkoX5XqsgXNWvxpfshRW3xSJGK28lz7BIp5yG/QiM+Je0r
	tadYjc2jGsxTaQictukoHe4P2kL2pw19nzJ1BXNqDf2cn2MRp3zT6Tf7i/WHgXMt
	QXRgWw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbdhq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f32050e72so537818885a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593232; x=1798198032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=;
        b=Up0bAKBE3poVC1eq+InbGitH0B9PJIGZMaxwt74TbeXdFL4fOoSlvDmG5gwNuf0p+N
         ZnKvqEk2WuPTdxStLaYNF8EbyDRk/xd5duI8sBAGOcUW8o6iylBQB1R3IQlGjHXgVHys
         miLfFFULt7uqB7PCfAWaYZjILHdxknd/nyLG3ghqvkkO2CIosGhSR81nFmObbYqJyPe7
         o40nKiaZOiFGjlM809ySlyS9re3UEaeTV0Lq9tDFX3RiUs3yH+h0X9XeMrSG1PiYK1X6
         iKNkn6UeGIsnOH5dlPkGJlFnqXKqNUNqIfOVUh2Zf7EqUMouyP1/WqjXKiezjHCRBAS+
         nroA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593232; x=1798198032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDIyw4pWKYFQo2zp7i3JRLM4SN7FPEv+LijrqClavi0=;
        b=wkTwWMg4fJymunpI9upi5WERAW5sj0UkZYCqSesaHMo0FQOPCo+Sb092bnGYMpQUm6
         t3dmhnX1sVeu6w/UHk/7a0JBhAV5q3xwfqMBUI7SU/0461ds4hEMsrkiO+utetUouY2z
         P+UOiVfydxmJHpgrzlVQDyQFXm/X/BoTBHlXVAfYjwJVMOozkljR6xyUNhfATkAyBujI
         fuINlwgJ1j9vVwGvDW+SIBmq6HsglEwCkWaLDXAxW8NIQZtTu9ZZiBfJjwpqrg6v7TmZ
         OriUw6q0V8wlzynfzdEvTsKU/Qg7IxWxbbTbLSB5SwRmdZ098TInbsFdlPKryzXSmc3s
         baUw==
X-Forwarded-Encrypted: i=1; AL+hErFR62DjKQnR0owkOe8AK3PPdZR8u/O+85DRNhLLBi9X6NjS4TfBwZnPkX+MmT5+bvYB8pvkmY9IDPJ6ZdA4@vger.kernel.org
X-Gm-Message-State: AB4q+uFKEFuG/s58SYNji1d7gc1QKMnPV++4oj3zpT/pR03lNIM0IIvB
	SmN39UJt2USbvnZRU+Z4RFEaUjHDZcvznp+FBYBSxSqV0f6ACBEjyaE0bugylchRrAbEoTdPziS
	oEcsJCPiGROYdiDpH/kVVpFemi9ZqzssT5rdkui4Hhm6cg/HvJuoMWfv6RXoSAXyqsnxvQbwdjP
	ti
X-Gm-Gg: AZFdTZecvloIhMyp/1itrLKxjAlvVVDz5CG27EHGQqN2UYObJ4ScuQkPYRwpT7bLnqN
	fcCVX032E/y8/1Y7P6omO3go7nlpSElmohzXahTcySPkmScPns1NtqarOzogmrIhldHSZe4AS/S
	17GdtP+ARs0vTUZCfbcN146NA+C38wuyJ//JDS2+iik+L9zW5LLMfZMRna9aNZwHquCkYhb3Vm1
	t8LyZi5Cnh0Ac74YJIOKVoEfmeaawMu1T/K+9R6/5sUJGd3ztEmIiYjW2iA/ltV+9+2ys8qnGIU
	nchNZmi6jtGBVNrajpoN+//ksThRXqoZvyELtYJ+u+u22gVa4j2XPmdi2+3Pz8aC0KqviSptH8h
	237AbpXmrtwuWYxJoDaqbkoDoPqBNP6mYEULDKRbLrKyU+DuoRmL7buYs9g9BnXngpreougrwO6
	LXl12RC5NkvNlGMebF9u+6BvBDsdsAIrOYYr8YpTKNMrdKoXxzMR8BS/dOyf1AzzPnY5lYW4uI
X-Received: by 2002:a05:620a:26e6:b0:949:710e:2ccc with SMTP id af79cd13be357-94f13e1e0fdmr643263985a.77.1797593232206;
        Fri, 18 Dec 2026 03:27:12 -0800 (PST)
X-Received: by 2002:a05:620a:26e6:b0:949:710e:2ccc with SMTP id af79cd13be357-94f13e1e0fdmr643251485a.77.1797593229465;
        Fri, 18 Dec 2026 03:27:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:45 +0200
Subject: [PATCH 04/11] media: iris: select the video core for HFI Gen1
 encoder sessions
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
Message-Id: <20261218-iris-sc7180-v1-4-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1193;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sZqYqU3FjBDijtWycGbYqJDi8GdqTF3eZvcLN+WEEU4=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslGH/ISok5ofTrHNDHj+Klk3Ve9i/uHqZ+mA1b1vLntE3f/
 4kBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJRh/AAoJEIs8ij4CKSjVovEH/jug
 FsKCuS3WZZP7DE0q5tQ9GWJm92rCw85SQwcwwTt5sWyKOJF2uCW6+X7N0iiAyamEN0KY4C7QIXJ
 J94UY1Ek+CtXImd/qJcgkojNH1NbRsaXAPl/EaB8aLyTesgZ36+lBSda2OD7rAzqK9b0gyinuQj
 /GOl8mSPqb8YDGNEb81iez+mFEwaI70jOg3pVIpMBFWK76R92YyFQ+Mc/dPtTuBVlP1ffAbsEOw
 SrJWuz3+H3a6u/YnDjyDm8gcbjLH2pjD+Y8a9JsuXaWlXY83aYTNkYQQ4R47Ws5ulX4L2kbYXDh
 MMD1k1xgNNY2Ki2oTK3y4oup4MSY6ePKvRZWRuY=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX8qqdDQctNanT
 AqIWRlEhN69mFCxBqanOhjaD5Y/8B8RkYdboaZ/9K9y0Go82RcucH9Z9hItna1EA64diTdW6ybt
 xNltAq5vrOlhIL2f4QHkW8vZzzmSys7C8w6VAxxn8IXDpfEYV93fV5og+eJu3x/BfL50+5j+Hqn
 LNmDjmh0RaDdUdbyM06lA0URyBWFSsGnmobMwuFlD6HStDNISoVnMkY2kVcMMx7U3V3J+rTdwBY
 yE+iBAwsR3n0mvboRr4KcTJiclbKKXx/i9U7A6NFT8bAbn4UVsH4IaJ6AfTl6YR3UhXSj14TbeM
 HoRcwxxPhaVkVdtpF/H1SD8L51WLREbcBqt+SXVm8ufKrsZERc5Cm12Q76ivrUB4EYrj3uDfrHN
 Q0TizL8WhN0s47dcqmiEOpHlbge40GMqqmu8yn1zxlP+24ChggZ+NrSDO0twDap3u528eHpuGRI
 7EHRNGNuaXnVCqMnSnA==
X-Proofpoint-ORIG-GUID: 47VQM9dWFMbA68VeopDcAy6wcjfxZXM4
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251890 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=ClRbyBwZYeV4lDUphtoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX/opfiQr22lkM
 4XQAXRe7ZPp7daMTxKoVdLuld0YjkChosYdAWjrgTkdHrIXke66t5S54UFLBHgdjCK6r6v9nIrj
 ii+uaWgE2Qv/UV36t+s/lI3xmFWSpfA=
X-Proofpoint-GUID: 47VQM9dWFMbA68VeopDcAy6wcjfxZXM4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

Only decoder sessions can set HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE. On
SDM845 the firmware then runs encoder sessions on the second codec core,
which is not powered, and the encoder hangs on the first frame.

Accept the property in the encoder configuration, the same way as for
the decoder.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 47e9147a9b6d..54abd4550117 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1084,6 +1084,8 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 	};
 
 	static const struct iris_hfi_prop_type_handle venc_prop_type_handle_inp_arr[] = {
+		{HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
+			iris_hfi_gen1_decide_core},
 		{HFI_PROPERTY_CONFIG_FRAME_RATE,
 			iris_hfi_gen1_set_frame_rate},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO,

-- 
2.47.3

