Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462945;
	b=HJRN4V5hHveM0XEk4dxBJ2enR+aoZaUwDQhWP92Z+vD/+KT3okxjGAu57/dTIQsQZD+T
	 wOEqBZ2IQl3dPYOD1l+gKfUctrmytXV6iYfHXhPSwbxCyL/JrnkcMGcHQHQnorlFwjjG9
	 m1Cicrrk9UCvGp/oD5hrPcSOTY7YjmuXx+ilUDM1COtrmqqwSK4c5W2S22JPYIyHf7Vmf
	 XzXHGftnNwBNbmT9RnA8jrw63r7qpdTE/uj0IX3cuE5Bp4GxZJOrSBepKE0/7ZW7pfr++
	 jaasRgcz19WbtQ0tZ/8Jg7kAiXihaQ9zDeOYUg/c/DU1IjE4YHR1ihQirR6gwq2tAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=;
	b=3BgkTD010zwaEdNHqMzJ3n3iFv7e56Ih1aPNiug9a1MVP1ZV8EtJpLYbFq+zJof5g13Z
	 ykXkh8ftxB8he8SwaDF/Ge+h7Jmn1vk4z8hxApKdQGi/5rcJXiNUsnAjbz/Xiwttgdb5X
	 YcjwJ7XSotfT9XU7dGSo4C8wYGK1PvlQeuL5gv4ToSSPs4dtEpW4FVHXxo0+kObMBbdib
	 zEaRMc1y0Q5vNTAqSiuies2XwIAyaiLRkNP5qqoSXUBhp9HpaH9Hqw80dNnPkCJAgljPz
	 3cLdiubYa+iQ++YQqkMnB3sokOIS2w3rw7PxD5hROCmFQcHkzfsG0xidI/T/qDfd/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bYd8Y6MP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h2YUUYAR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5875F606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5875F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bYd8Y6MP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h2YUUYAR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6jXs3166634
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=; b=bYd8Y6MPaz6PJTBR
	Oll5p6iU7w/bjF9yyV4yl2dkuG+Q0cvb0VIcIcejqCOstwse313zlcVXa4vnceKd
	r7jgSon6oYO0EczHippq39C+5fEEev7Jwi9cC5y7RTDfQHIA+psITKv+oY0USpna
	wkQbF/2m1gWvrs9Yd6Ghq28fVzvKPnrtUWZ1kdlcyQ0QKcr+9Bi6YLt/MU9aQ8nx
	iwqoYIxkNiJ2dJWNSMtWnpIeqwQpHCuAK5fP3cCGQIFRWG2p4O4xRLucZg1Asv3W
	zr2BliqVCi5Lyn+JkSWktYKStnS+SfAy7Ew83GVlRkieMI2Af253e43zPBKMN8FP
	jWgJYw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:44 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso1480616d6.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462943; x=1798067743; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=;
        b=h2YUUYAR9u5dyMEfJsK39N2Bi41vfea/PQGeViBHGWmPELDySSkRPtviecp1Zj13Zd
         WoMV1tQMX0lYC4xD0H4DIMaKLAlGzdMd5rOYkdc/7dslc6R6UQXBkMTirvIE2BxIfvml
         hT0S1+f33MHNtpRd9+61Qye7msWbAYryHbTDN8GUnZe3rQsROC/Fk1JD4KhAi1m6AgwP
         1AsZKMItqqke9Si5JMzO8Wn8u99bD2k7hj33EJTldPQVPf+I/QTEBA1T82J7PWs9T/HE
         TT0/fG+tA2Nqixy6gobk0ew/95kNGvn6Ftnqg33nfGbn8Td1XCGfanZuoBog+X/MqZHH
         H0OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462943; x=1798067743;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8shCp0ZsOV4ciMDHqmJ+dvs3xNtNFKGdl92Ur0xoRPc=;
        b=E+0BvfJnxAWAMaTSkCH1DOPqtxKeLnPl3r0RuTeCGrovNlowahGEOhvFB40EqNmkvK
         ils3EH5sdYewd2ef046nYwu2j5ttP3DycwfrXIzReyGJJp88ImqPsurqsxTMisNjbDN2
         nT5e8x39Z7u6g39Nd+oVGLr/OjEe6o72C2g0UYrXIRBmVIIWFKEyB4OVOizpzgk8cJcF
         mGx/Adxmz6aoVVoG6tGxmvQp0Rz2itPgIO+/X3sWoym6uaf/yAcMgdoabSEXk25phdor
         3j1dVG+iHbiEBIVM69C9rUxOAI8M2gJ3wvoviN+kBDUdOd/6wQAH0mx/4ehsvZ9uyYTO
         vh6Q==
X-Forwarded-Encrypted: i=1; AL+hErGOx0MDgsoTtG+SoRJ+JXoNrg7qcK8QZ4d8Ko8fYZ8eR4lrtBAY+UwGyvz4s2jatdz6wYBE0uW2mZvE0Sjt@vger.kernel.org
X-Gm-Message-State: AB4q+uGPk2zkV8qoAPev77SFZi447aOCPMA6mv/RS/TogFOsk5OtiAe4
	corwsVK+HI7f1QHUcOlQF0nOqrrzjjlhc1+ip0VEn9u9Klr4Y1FiZCHoohuwk8AotMu/w8UOCIx
	6DL92YSe7gcfCD3/kpQPrzQSWIIXij6VUel26JgI/wnIhgMZg6TnE9o5ZjybZbsiza/gd
X-Gm-Gg: AZFdTZe6w3IbMjM/hffepOOoZEcjX8tOx/IWOe1buFmwOWpRLLrG4D/wq+bjTC05qc0
	baQjbFlep2crpvNFbFsmd5hnGk3tnal0JOPK3SxVN2eyL/GS6NsO7EQ9pMMGyBuWBgTa141K8bW
	ePrmM05Fqt2iC5qr5Knf5EhRD+/VrIZMdgen3IuuFoh3T4d4gZCPujGFDXH1CsErMTndLRTvADu
	2YDJC3qmJm9DPa/JcQwEm8Lsw7yzHRM4nVMdIjB5N5N7hLuxj813AkvKSLWPBAE+xuJFukToXfL
	kGMZEm3IrswRX7nqnLqsHeleHpAdKxGf+JV1/MCJdXUKU7NiAFFib2+IpVhPQcAyTJ79YgChHkq
	dAKT0SteZhMjXRBNOZYI0NxfnSrcxejH/zOoIGNBmp50pFQW92TZ4BlLWWl0Ta09/3/2QKOUXri
	+r25rrRqvAmiL93NOPlXsCfvpPCpkAyKlb5Ms9uBqe1r+cV47IhyOMQdJSx4mNEv86XJ/lgIx5
X-Received: by 2002:a05:620a:1709:b0:949:698f:8bea with SMTP id af79cd13be357-94d8013a3dbmr713181185a.34.1797462943242;
        Wed, 16 Dec 2026 15:15:43 -0800 (PST)
X-Received: by 2002:a05:620a:1709:b0:949:698f:8bea with SMTP id af79cd13be357-94d8013a3dbmr713174785a.34.1797462942594;
        Wed, 16 Dec 2026 15:15:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:49 +0200
Subject: [PATCH 18/27] media: iris: don't return a LAST buffer while the
 capture queue starts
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
Message-Id: <20261217-iris-gen1-fixes-v1-18-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1753;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=q6GqbHJpsz6An/RMEu0pER7Sd4+zQ2ZN059UVXp/lZ4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtuj2ZqE2ATiP8ohAare+9ZTH+fCr5zo8rNp
 4PPKNO4KFeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbgAKCRCLPIo+Aiko
 1UfnB/4zgAp+dchxvcH4pAjZm7RpxO6nYSQGPWnc62r25SCk3oqGfTxlNJq/Qt5gruR8bb7a/EI
 vU/o55Ib6+lHCE2DRo/drqFMHoATSrcAQJxru1zbcXXE7HNb9OUg0bStnsJLxjXrEhsgcw7aFI1
 u4PoLHBYlIVZ5S49VDBVcneihoyw6Vj0ccSUYOlv5yNKXSC3oly7ZTP+JxYl41viW+GT4eUnYWO
 Wyl3cbi3d+o0gbKB4DqTtgAIBvle12/Z7zcahnR9ASr/8ixpfgUB1VAV9xiZ6NwC5d01u3DF3BL
 tonQQVYJsXWIl0FLmAhNffmyLxbe57y2TcLbbO7gtXQVpyMZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: ntyLPcd_8GJ68MfqR2SvfugjMqn97_nb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7UoV/7EmJgGa
 K6cQHwrJM/LqlXsigRN67mIgF4Do4P+FdzkFoEH4eN7ccaRLKUGCORfmhHRhSdGlafakO0WTzg/
 bpSMLcJphjG6DTLv4ML1VKLomVk8e8xHJCAlsJ4aakJqoE65HbmL3pf3Z9e3m5iXSo4fcWPIYNT
 Zyfk6JHij479diR6oxp6swoe5XVX9H2Ait1BWaloqlB+5IIkT//6u0+Kj1Uyv6+A4USEmAs2fAH
 zoPPWx32eTSxrsXymWeW+DbS00P5nqgGSP4uQHQgofPMXt1HwRIc/nfw82ftGMMRuwVnlDl9bY+
 BpGQeTQsKQOVI8SID5i8MvS5YFWmbrWMI5o5+GA04CkwPqMYxHJaq8M67uVjsGG6ynTGIVe4YHl
 6/1aQDWpnulUPgOlnq4pGYFeBdBxrz2OaTr3fEUOihlyrv5NAPiIYlcT41TjqITyL8HIvkTBfUv
 Zyr0EDLwFrCs/KQ1zRQ==
X-Proofpoint-GUID: ntyLPcd_8GJ68MfqR2SvfugjMqn97_nb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXwGYnZlQbp/vz
 9MD/vokntgPyJX8K4QOBXwO+CyA5drDovXfkNRePLB9drFkRDDFJNF+2b9DGQcj1t/CWn8bOs+W
 E3S0Xla/irdFJH23qtK+X/6jRehgJ38=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231ba0 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlkS5Wjw0XufI0C43dAA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

FFmpeg ends a VP9 stream early after a resolution change on Gen2
firmware. FFmpeg stops the capture queue as soon as it gets the source
change event, so it never dequeues the LAST buffer of the old sequence
and last_buffer_dequeued stays false. When it then restarts the capture
queue, vb2 hands the queued buffers to buf_queue() before calling
start_streaming(). The resolution change is still marked as pending at
that point, so buf_queue() completes the first buffer as an empty LAST
buffer, and FFmpeg reads it as the end of the stream.

A LAST buffer only makes sense while the queue is streaming:
start_streaming() finishes the resolution change. Return the LAST buffer
from buf_queue() only once the capture queue is streaming.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 1ad0826da1ec..6e0a09bc756b 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -333,7 +333,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 		goto exit;
 	}
 
-	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type)) {
+	if (!inst->last_buffer_dequeued && V4L2_TYPE_IS_CAPTURE(vb2->vb2_queue->type) &&
+	    vb2_is_streaming(vb2->vb2_queue)) {
 		if ((inst->sub_state & IRIS_INST_SUB_DRC &&
 		     inst->sub_state & IRIS_INST_SUB_DRC_LAST) ||
 		    (inst->sub_state & IRIS_INST_SUB_DRAIN &&

-- 
2.47.3

