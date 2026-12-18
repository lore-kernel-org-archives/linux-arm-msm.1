Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594970;
	b=Z+ZJwMnSoNnyGvhpFR5GLxA1WaQ9nQFzABhRYz7ee2HRYgJB8s8HVkFow4T3cdU0jPeF
	 VWx7F00UfV17NvRL+zB+BJ6wx4T4KBh2cL9nVvgc/YYPO4Igg5hR0Aq4F0YZBB1i2z7r0
	 CKgtSFgtTwwl06ZCDaW9HwJHmArDAadIsr8d+keOYMN0C/BPIA1Ucn7O8LIuR9mOGyWjo
	 33l5MLTxc9fhyHxlzZobApOP3IqqEA29c0qG1khzvFiNmfyVGQ8cyDMJs9D5D+vuz/WPu
	 ow37hKjvh4dx45Wf/IemoCsfiKIRDJte2FnZ6SZQpngA4n7CbbLgSEsBBjkfCpjeKNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594970;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aPQWeknY+wReOOoidUKw/8R1DvnngvQQS2E/Mt1W0NA=;
	b=p6Xxyhrm9mQbubIYeJ4cSThOG8DAT+Cr62GXBiZzWzJmPeD9RbFYSVoVNmRt2mHlVFgp
	 lUEqSILi9iQa/J5/l3vHf9NNBv3WYCZZ36+H9QVBNkiQSgfBNyN9XkZaC8e2jX+dVLbVw
	 x8DIzWH/2wqqzUP+w2oPKNXlRvYtZnha/oyJZfrGg10csIhf9JStpxYl+KRV31ogcC07L
	 UOaKz3kNgiiJzvDsR1u3Sj/M5nXqM17C4M8Id+Y3F2nANKEcBIZejQxWgCUv8M5Uz4SeU
	 Nz9M9yXqG9ljzy45cF0jpAyyU2l4N4J80LOQnNDy5j21AgFfh2fLRlt9ceTOIdVs/5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8FVZk+4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmHfZEMw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281F060A3809
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281F060A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8FVZk+4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmHfZEMw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfvXV1523940
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aPQWeknY+wReOOoidUKw/8R1DvnngvQQS2E/Mt1W0NA=; b=j8FVZk+4I1SQf/ak
	YKw261reFgzQQrxj9LkGJ2arB21FdnTRbxEEJX24jlPVG2Oyd5E5XRF9hY9+S5Ft
	MatclAHhnTMy2gi9wbd3GGLIaMdER1MxiOVQU2zD7Iqb2HkWfjk5JM0q4ZhLtvMg
	cLX9QzAT1oc9b6bUCNWpzR8+SC97F/IwCBOLKR4wvy6mVDG7MUMNks0VHxFkhhjr
	DHKNGYdY1a886wKI0YGN4o3FDesdOHemu0aZASfgKtl86cJ4JAKon2bWuUPhED39
	mFt7U7z9u4HWEGY+7RRH1MOWioLMlWQM8CdLxIBfxbYBaFsuHV1W+rhBaKIB/AmN
	+AhYLw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hugat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso288794085a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594968; x=1798199768; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPQWeknY+wReOOoidUKw/8R1DvnngvQQS2E/Mt1W0NA=;
        b=TmHfZEMwC8bQpMrOMjvsVjWi57rzbbnkHT0JBPJEcgGtwaAdgVgyropOMIKK5e+qiq
         xwnUGtHwA5A0Yo/OFFoDTv+gSK31p06D7r3yuNqVWdMPh1lDYtGzqgzFsY474HKlRQY3
         0pgr/Uhc4N2Vd5ZP+2/fUdywTSUI17zzfIiGBhq605d1ttJ+hoPp+jfF6q1NZeVuWiVK
         KIb5uY8WM1mSX2V2uzUmDiCwyykBbQKvXJfoRikAApZofipEr72O9M8aM1EQ3/F6TjcP
         NF4GKp/v84jKQMOQ+yemdNuVd42KXVB6FmzLX8MlJ933AtwfrS5LjtUSttpqU7aNq8hS
         oHrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594968; x=1798199768;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aPQWeknY+wReOOoidUKw/8R1DvnngvQQS2E/Mt1W0NA=;
        b=nnd8+gRu6q+milWVwQO88JB2Q4e0rpRY3RjFg2sajtmrUMdB8tQmuaOSsq3R7kPQ9i
         +CB37eN2IKoZDiXPQ4mATtLU11ackjNoCct0kvXkxnNYw659Wx1mLT80R4hAr5cuYC6M
         uNXSon8OZ/jn4jPSTIgRHOVbCB4kqGJ9xu6s4o7XdgclXfIYLC7Jm0FeTUjA1Hjo228+
         2atvdO38FLUZI/9SRWuQ66pOGWGukNhwLFbggeASfKvoM90dlOOHqiimAmWQPTmaN1u7
         7BNzgK1qpzToZOmjveyVrfodDQBfOlDuZRUJPA6G4EW3/QfyAViBNvV9LNpScL0UvznL
         KaIw==
X-Forwarded-Encrypted: i=1; AL+hErERXpC6OfnVG67Q7MZP7o9iOnuXB2qFBCTsWb45/7aQdCNXW3nfXRHZgeQClk1JB9pDWlmIjoeWyptObL2l@vger.kernel.org
X-Gm-Message-State: AB4q+uH8zcDxosi2UkZDIrzwkrzODG1jJgTnF+4Fts2Lk16UHSdvRUZH
	d9oSKwq0xw1rG186ACqKWLM6FgQzJD/H+6/RCaUsTGWozYoum9GiwyJGjhT8rmgwf+jeEv2x0M6
	bhyDSfJf7EM5TLJFKqgjnEyVURMXSUDqy4l7F10wU7en4QxZnOwOSectUnVeqzufHRXqz
X-Gm-Gg: AZFdTZfO5kM4PbNiLISdYouTG9/NGV90R6GjuzEo3v6o+DsVdH4Nn9TLO70Re8oR2GO
	w+zXe7w+unBvrhZOHK16r5OUtwNZWgNUMwjmBpAyJMgKvghzfrFRL+BZIRKJS/PjJXgRP3EmDtW
	FeGrKrTHE21BXXmus+J9O4PDS/zwWCE2DIKD5F1h4GcedfMkW0ywyzj0B8/+ap1NIUIuvJ6aLbF
	vpsHk1ATYsp8r7ueU683vqna8cJjsud795L7uMergPvQCZGwqRpjOpSmjalS5iZ3ReSYr3MQS+I
	HZiCGPUfPOUQNOr/pqJjAq9XV6iuZInO1AdHu81DpsYHImZRYdvMe9UGvmFkY8jNGVwr+KKhzJr
	yR392/a9YianJscpMaFaP1aZ8Bc/bf83grjWK6OCaD8qIal9CTwDkFVpp8jV0E/t6FAPGG7sbr3
	ir84fA+vzxMOpjgcRbqPQehgLupzzpWxNSEY5bl4Q5iW+7nEh0hXQqNFYZ4f+LR2FZwD732aW/
X-Received: by 2002:a05:620a:4502:b0:93e:c12c:9dd0 with SMTP id af79cd13be357-9504ea65cdcmr355606685a.80.1797594968427;
        Fri, 18 Dec 2026 03:56:08 -0800 (PST)
X-Received: by 2002:a05:620a:4502:b0:93e:c12c:9dd0 with SMTP id af79cd13be357-9504ea65cdcmr355602685a.80.1797594967888;
        Fri, 18 Dec 2026 03:56:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:35 +0200
Subject: [PATCH v2 12/26] media: iris: keep the DPBs over a resolution
 change that fits them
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
Message-Id: <20261218-iris-gen1-fixes-v2-12-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8491;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=hnzCPEumEJs5PdgkOt6ROLFOMlQXWPXWITR2ZUTo6Pw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR83bpcubUm/RZOJlCO7emdHS+jYhSTyqrRNF
 7JtqGYoM9+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNwAKCRCLPIo+Aiko
 1XK+CACynWShUCDxuPC9onBWXcAyd3a+VgnSKkq5u9teSRM0WNUD4LyE1Maq0pVBM16WaqnZeKO
 wDFLZNpo/ysgnslnyeskCYU3TNp7MiJjz1jqVffti/oi6pkYWq8iGIPauPZ9T2GJRgCoXi6ffjn
 GLd3qZWm+7Yv99ickPzhyTQyA26Y221OqXLgZWnFkBew0XvkA4vBOuns2D08mfvbq90H33/Jhlk
 lAq3eLpKtEglMV2Q7Hwrx+9AjN1lHpRgTllCj6O94FYhb7nQkaACxfXD+H/79tWXwNH+lC8zYiQ
 dlRRMEmnH6+iXpRnv1ZKMGPF+uCAYEji+VE2bpRmlRx48jnY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f59 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=yDYeW3pEI1CGKGk8:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2c67xlo8YjWWm0C6krwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: G6xjdgd5aFo-jkodlnaKzjw3kEcutW-D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+q7rvI8pmIli
 92AIrbApHo35K4W5FTG7iUJ6qrLFXMm3PiMw5k93SiZjZSRnmGIazOdqmPOMPcc0zqewlaEf1hq
 eq1vNQKuwkUnTGYtnCv+tiuvM1WlB5vPPDLGEYJq5GuBJDTiUVe1C/5ijAjeC7rUG2GlTiIXRzH
 iDC5tl5m6K++CvF7gxzaRjiACuMkdCCoAmd3nQGc83CLz6rH5PjzOlSeibs/u3u7fp31fti+j2J
 +fNfoeUO3d0Qz7xhc6YzTgPKHgwBWidxQ1HJy4fUYg5Y8Rwlv/hVNMLmJHXDIE9ds3AsAzTF13T
 Stkg9eVnzXmCdpUWasIb5nTTHfctfwfFG+LH5mw29K0a7a21TAGaRclvSKU5kcqpOEwlKyDhj5m
 WYy0ncAJ68dGXoJUQQFjCgeigARYnrGqmDCvACXcg50JVBjXjsj9+JEh3whPa9SpaRisTsnfxs7
 zVkaSsldfri6+TzKgVA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX9w8dkWGS5pUV
 8LSF6WIV9uNJeBQR61CAAgQTyF837KJ/vhYw1apYukwVGipmimX9bCK1ivQqd0eyzhZyLYPUqUN
 MIH1OHNV6uLLfiRPl5JwOWVv+8QlWM4=
X-Proofpoint-GUID: G6xjdgd5aFo-jkodlnaKzjw3kEcutW-D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

Every time a client restarts the capture queue after a resolution change,
iris_vdec_streamon_output() frees the DPBs the firmware returned in the
flush and allocates a new set. On QCM2290 the firmware crashes right after
the replacement DPBs are queued in every VP9 inter-frame resize vector of
the fluster suite, when decoded with GStreamer. VP9 frames after such a
resize still predict from the frames decoded before it, so the firmware
does not expect the DPBs to change under it.

When the firmware reports the change as sufficient, the DPBs it has are
still large enough, so requeue them instead of replacing them, as the
downstream driver does for this event. With that, the resize vectors no
longer crash the firmware, and three of them decode correctly. Add the
missing ones if the new sequence needs more of them.

Changes reported as insufficient still get a new set. Do that also when
the client only sends V4L2_DEC_CMD_START: its own buffers may well fit the
new resolution while the DPBs, which it knows nothing about, don't.

Fixes: c1f8b2cc72ec ("media: iris: handle streamoff/on from client in dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +-
 drivers/media/platform/qcom/iris/iris_buffer.h     |  2 +
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  1 +
 .../platform/qcom/iris/iris_hfi_gen1_response.c    |  3 ++
 drivers/media/platform/qcom/iris/iris_instance.h   |  2 +
 drivers/media/platform/qcom/iris/iris_vdec.c       | 62 +++++++++++++++++++---
 6 files changed, 64 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index c98ab7c6a312..bcd958fd97fc 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -529,8 +529,8 @@ void iris_get_internal_buffers(struct iris_inst *inst, u32 plane)
 		iris_fill_internal_buf_info(inst, internal_buf_type[i]);
 }
 
-static int iris_create_internal_buffer(struct iris_inst *inst,
-				       enum iris_buffer_type buffer_type, u32 index)
+int iris_create_internal_buffer(struct iris_inst *inst, enum iris_buffer_type buffer_type,
+				u32 index)
 {
 	struct iris_buffers *buffers = &inst->buffers[buffer_type];
 	struct iris_core *core = inst->core;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index b969edbe530e..cf6e27f79f7d 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -109,6 +109,8 @@ struct iris_buffers {
 
 int iris_get_buffer_size(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 void iris_get_internal_buffers(struct iris_inst *inst, u32 plane);
+int iris_create_internal_buffer(struct iris_inst *inst, enum iris_buffer_type buffer_type,
+				u32 index);
 int iris_create_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index f26a68973eff..c540323d00f0 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -238,6 +238,7 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 				ret = iris_wait_for_session_response(inst, false);
 
 			iris_inst_change_sub_state(inst, IRIS_INST_SUB_LOAD_RESOURCES, 0);
+			inst->drc_sufficient = false;
 
 			iris_helper_buffers_done(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
 						 VB2_BUF_STATE_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 4e7eca65f0b9..7f32c16f75a9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -188,7 +188,10 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 
 	switch (pkt->event_data1) {
 	case HFI_EVENT_DATA_SEQUENCE_CHANGED_SUFFICIENT_BUF_RESOURCES:
+		inst->drc_sufficient = true;
+		break;
 	case HFI_EVENT_DATA_SEQUENCE_CHANGED_INSUFFICIENT_BUF_RESOURCES:
+		inst->drc_sufficient = false;
 		break;
 	default:
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
index bcc44443dd90..2482342948b8 100644
--- a/drivers/media/platform/qcom/iris/iris_instance.h
+++ b/drivers/media/platform/qcom/iris/iris_instance.h
@@ -50,6 +50,7 @@ struct iris_hfi_session_ops;
  * @defer_capture_setup: wait for the first sequence change before setting up capture
  * @first_ipsc_received: the first sequence change event has been received
  * @capture_setup_pending: capture is streaming, but not set up in the firmware yet
+ * @drc_sufficient: the last resolution change fits in the current buffers
  * @max_input_data_size: max size of input data
  * @power: structure of power info
  * @icc_data: structure of interconnect data
@@ -103,6 +104,7 @@ struct iris_inst {
 	bool				defer_capture_setup;
 	bool				first_ipsc_received;
 	bool				capture_setup_pending;
+	bool				drc_sufficient;
 	size_t				max_input_data_size;
 	struct iris_inst_power		power;
 	struct icc_vote_data		icc_data;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index ab1b351c4ee3..c49ae3fd3723 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -398,6 +398,49 @@ int iris_vdec_streamon_input(struct iris_inst *inst)
 	return iris_process_streamon_input(inst);
 }
 
+static int iris_vdec_update_dpbs(struct iris_inst *inst)
+{
+	struct iris_buffers *dpbs = &inst->buffers[BUF_DPB];
+	bool keep = inst->drc_sufficient && inst->sub_state & IRIS_INST_SUB_DRC;
+	struct iris_buffer *buf;
+	u32 count = 0;
+	int ret;
+
+	list_for_each_entry(buf, &dpbs->list, list) {
+		if (buf->buffer_size < dpbs->size)
+			keep = false;
+		count++;
+	}
+
+	if (!keep || !count) {
+		ret = iris_destroy_dequeued_internal_buffers(inst,
+							     V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		if (ret)
+			return ret;
+
+		return iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+	}
+
+	for (; count < dpbs->min_count; count++) {
+		ret = iris_create_internal_buffer(inst, BUF_DPB, count);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static bool iris_vdec_dpbs_returned(struct iris_inst *inst)
+{
+	struct iris_buffer *buf;
+
+	list_for_each_entry(buf, &inst->buffers[BUF_DPB].list, list)
+		if (!(buf->attr & BUF_ATTR_QUEUED))
+			return true;
+
+	return false;
+}
+
 static int iris_vdec_prepare_output(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -409,11 +452,7 @@ static int iris_vdec_prepare_output(struct iris_inst *inst)
 
 	iris_get_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 
-	ret = iris_destroy_dequeued_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
-	if (ret)
-		return ret;
-
-	return iris_create_internal_buffers(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+	return iris_vdec_update_dpbs(inst);
 }
 
 static int iris_vdec_start_output(struct iris_inst *inst)
@@ -557,12 +596,19 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 			ret = iris_wait_for_session_response(inst, true);
 			if (ret)
 				return ret;
+		}
 
-			if (!iris_drc_pending(inst) || inst->state == IRIS_INST_INIT ||
-			    inst->state == IRIS_INST_ERROR)
-				return -EBUSY;
+		if (inst->state == IRIS_INST_STREAMING && !inst->drc_sufficient &&
+		    iris_vdec_dpbs_returned(inst)) {
+			ret = iris_vdec_prepare_output(inst);
+			if (ret)
+				return ret;
 		}
 
+		if (!iris_drc_pending(inst) || inst->state == IRIS_INST_INIT ||
+		    inst->state == IRIS_INST_ERROR)
+			return -EBUSY;
+
 		if (inst->state == IRIS_INST_STREAMING) {
 			ret = iris_queue_dequeued_internal_buffers(inst, BUF_DPB);
 			if (ret)

-- 
2.47.3

