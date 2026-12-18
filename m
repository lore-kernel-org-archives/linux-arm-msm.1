Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594981;
	b=F03PMUBLi99vLFuF6dDXvdP7Vkzf83/sr+FEdEI4tcmB7qt6sagCv2dyM+mlIz728/Ml
	 2360w2imm4fc7kizbFBJBOEQXyejC3iXMEQP6BhZ7PI2OvoXPK2czzi/W63xpZDnHVDiW
	 OF6xwnvmeDxk5unSxASsCSSpBTujnPe2GXhvTKYV0Rv5a44eJNSdOAul1eS/V5mlhLmeQ
	 JjPJHENREmVUF64cvdHhF5M2geAkfwaNyX3gs3IEVFvPstQxE3jWnV2Fz5JVvjbARDN6+
	 rKdrqX4rA7Jml1cae4w17lINYEydz5bSleGVIRrftmhp6GBlxPf1b50goII7cJjtW9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594981;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=;
	b=Eb5Fwki/LhYLtxV/0LIcr4zZjd7CN3Uh0jOn7yqpazZn6aWvM6Akb8vs46xqZHTmZ6da
	 rGm1wLBBL9S8bpSTHUW5KrDVE3lSRM9mNtIry60lXXigiPNL9Af9YnplkTlJkoQddsbZt
	 PmpsJ0j85kOEk7AGhZ1C209rlPTGi2ApDeuIlymU/e6VscefxGrsHOMVUoyIR6dFn0utz
	 WfVNNrYzHhjqsgClNFMqXdfC+GaqGMPdljW0BIm4UmNK7CXODGE/HwAlJ7fZvSYy9JPu6
	 JHf/CGe33HR/6858+VrtbePBUSjOHm020GBYbtthTcVvm6FpQZJ0ltwc1wgABKWRBaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TO0kX1F8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bB5mp0cQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46541606A680
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46541606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TO0kX1F8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bB5mp0cQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfrri2075045
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=; b=TO0kX1F8P/oQqCVD
	7QNWuBrDnshL8QgPFgdd3KN3wkQ36KZ5VJ0y2EZctxU7tq5EUiKMEXa+s2nzF5+R
	tEsGgmEV+zknKy42XJy6n68x9Ci3FiuZzukUX2Jf7K+nyHpJHqbcuHLcWFBcD1EP
	V9SKS3TFNs6ErXda9mTYwHmHyBVbFUWUyB0yBM8Wr7a80KhKc4vV1s2/XrdWaAWM
	OyvnR488oX4scYXqgto4c+KTzMqErWlqV+D7Fp3PAgCO0YWUCh3iXjdltt4V6ki5
	hMgYl1dlvDP1We+JY1HrvEK0aZ3IPctyq8ea11fzVanN6Jx7WvD1y88raapa+Fb0
	XnFBsw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a6au-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:19 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so445465985a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594978; x=1798199778; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=;
        b=bB5mp0cQkFlQTlDaEHXzqgivnPpUUtTmSod/oV0GgmY6KSRd4mIZtjlxSmc6uDzdm8
         Qm0o6GOoLVlQTyWxO1xH7fDShNcmd2zU9L0X2F3XOh8jr1maQqFeQWwT6ijluKqk/cP7
         D7nn+RvUeMcvjTaN0y6V9KZeLljsmjubRBpWcAR4+IRbeZbyfw01gl8YAaVOtkqbCpaV
         Zv0ZHOprHPr+QvaaifAHHQkBGh5v7pcOTNxscPh0YsWRK8QGiCjSjcetsRKX6flTc1Il
         ucSyyBJz6gHWlVQnNi05YBd9VAKXzkxEzLDozTW5jwnLEPhnUXonkQKp9bi2Dd4/WR1s
         uOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594978; x=1798199778;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1j4JZMyvYw2cKCvyKrjeBX05niPGod7UHHhKhMjn87s=;
        b=nHFSC656WneFf4A9sGt+B1mvoE7P+3Y59HJkuUHX5J2FB3CUmtBRQWEfuFncZM41Iu
         FEdAxt1KDYpPudO8b/vV63lpfs+dOWNi5kelPkTWpv+HhtJThEmb1C7HFE3EUtw4rD2p
         YL+NfHwS1Bpzkl7l8tBBJS3CP2MLjtigq/sl7zxpiuApHShIYopjXwyDsIAL4VkAy02B
         n6+SQjRNEu2GK+TcsFU6ZBoMG6vBE67Ezv9R3uzHRt/Whv2nfs5rqtRten+x6OD/oisc
         FUIQi+HJ7tUhXwsMl/FwT2VPq10Ae6qIZ6L9xFIEQi7Vy40MSVuNP0XIrolEBMCY8r2O
         IbzA==
X-Forwarded-Encrypted: i=1; AL+hErH0CJiPbr2J3HLtUQCDw+7EMCv4s0BRrFFQehSCsB6C/IdJC2kDDrcRdvE6m5gqBK0df/8muhpeME94hq7X@vger.kernel.org
X-Gm-Message-State: AB4q+uFsT+NGHTTijlzSwZtiux3t370bwXq+kn8FKV0peSoCs0qZxlR/
	FpmxPI0wJRx4eHBQcVJCDUXYfa2kLQN5azyX/ZU1384WUqMsVCnWbv2HhOwYzTT6rpnaQUDVliL
	CMwI/v40dYuTHIKRR9PQgrpWrQu6FGg/QyWH2NOGdYTFtI75RFf48HGD77OSyB8XrzIL4
X-Gm-Gg: AZFdTZd4EGWOLgkhsu0aLAOqotdAmX0b5g4ZsKWZqM35fEesnQv9EjxuKwIGd5kDqRI
	dT7AfjjyI0uqhwkTCcbkUp4wP6feKk0GWJkYGYD26jYwgD2N90lP8WFCoXnnXJjch9uAjmgoxLQ
	QufNIC/6PW0uun7mePvvrirYyJLDBy6rQ999m0VvPWkqAMklOTBbdjfchlPN+06KFg5JV9ni0EH
	vUKEW1P8T7jlQlbOrWzCpCEpWa2is5vpzHhA5GoW0pISbjsQKaH/0y85wnr7IWQYsJSmaSfbJtH
	sH+NHqzzgpLoTGkFuDIWW8dmXRjWqfHhGTwbBybSf2NrvNPn0nuWAHzORqPwSe6Sa6AQ9wStesf
	P7x4kuFIj/3VJLnU++HVxg+kFjt2V+fuBL3Vh8+aukRLBiE9AH07e828aqf82Ed1B8sTT5bvtNC
	zOvjVCLMMj2xWN6AbXffL2i+u4oDYMy0mPfo4Wox02TvM0x2xhtZ2S2zkMxJN/5X17zuin2sf7
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id af79cd13be357-94f11622913mr880385985a.19.1797594978454;
        Fri, 18 Dec 2026 03:56:18 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id af79cd13be357-94f11622913mr880383285a.19.1797594977897;
        Fri, 18 Dec 2026 03:56:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:38 +0200
Subject: [PATCH v2 15/26] media: iris: fail the queues on content the
 decoder can't handle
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
Message-Id: <20261218-iris-gen1-fixes-v2-15-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=i+SZGqQ53vW4WTJ//i1mTHuzy/PFMfwyKMJ5bB1lQAU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR84RO5auDe6eKmvI3bynoO2r/LlaAFK+HNMx
 PqVpZnWB+KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOAAKCRCLPIo+Aiko
 1aO6B/sGm2P/R5gdGLLKh1piFiBVfZpcgmdF6yiDdkwd/y8AucEIWUsEQxCiqVAlmCrZL81ie1v
 gjF36c6HYRpkrM/7T4Qbdh2wSQw8+lZ7rDgBqgB/YUxUuCEzdGHzLn9s+20IpDMW59t4LV5hgaI
 SM9W4I1gybhxO6AeDbH8sMGlJPaUS/2OxJCBazEom/6aGEed3W1UYXAA2P/mk/G8kuE9Go8a+e4
 wkbRBjlvR7b8sJkC6/XOH4VHAvtGS941AjmZ1ibohjjcRvSUF+zXagbDNzaEFdedwjN+gqbf+JW
 d4+rglsXhZgveaEnPfjwHqNONooArM/499Klvz0KuIpM+Wxr
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX6wiESOtjgZVw
 wXYEuyA3KfZrjOhOi54400TLCFwif6M4LdsS7kJJSCarzL0nKJ67vT3lTEoJaHl6DD8780Vpj/0
 hc8/3uQ/euWls4Kd4UC/YQc2yJAUBKwoWmnSmmDrgLClRu6iMnx9fp89wtkYS3KzbvY6DOJMaa6
 Z+TczbUoKUQjUPhydkVpZ9SKsLfMXX3e/P2O4s8dzhtjD40WjtXiB9x1xyo+/aKeMjFQ9X01+/k
 s+V7/Tg4kWON1BH5r0kk/DsnXExRd5xRdkNRgG9WZ+Ck7L4DC/RSuXZ9YMYiy1tnake09nsfacN
 XKips3iFlX8ILwHaPjcB5qyRNN3Gv9ioDoSPGQyfCn3qlvkN8bp3PESP7nUQ0p8++959vC+UbYB
 WKxzeXkCMYIGOBhwG2f8QPXUQ0pgFq0EEuf3YkyWX0MRERUoa9weKrTFmAb9Y1bvWARMSeJpfzL
 wXJBgwJ///w3pExQvOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX4nx8tzps5hQB
 7rX0+D+kzddH6xrWvtjZaGDK6GdyH+u5zRBV5+wq6BtlwXHeaXXutrITngbKx2KDuK9Q3Ej5obt
 RK+DU32tSGekhYMRca4wUfeMA42O4fQ=
X-Proofpoint-ORIG-GUID: 9uxiVJ7YV8Fiu1TTmSdkms_lTljHRtSi
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f63 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=V_pYxTdN2Q6acdh5KlkA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 9uxiVJ7YV8Fiu1TTmSdkms_lTljHRtSi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

A stream iris refuses at the sequence change, 4:2:2, 4:4:4 or 12-bit
HEVC, or interlaced H.264, can leave the client waiting for frames that
never come. The firmware reports the stream properties, the driver logs
"unsupported content" and moves the instance to the error state, but
nothing of that reaches userspace: the source change event is sent as
usual and the queues keep working. FFmpeg then waits until it times
out, on RB1 for interlaced H.264 and on RB3 Gen2 with Gen1 firmware for
the HEVC RExt streams.

Mark both vb2 queues as failed, like the session error handler does,
so that the client gets -EIO and EPOLLERR right away. A player can then
fall back to another decoder instead of stalling.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 94c40209c32a..5c39260df833 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -170,6 +170,7 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 9bd3b005b054..45440cd288e3 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -649,6 +649,7 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			subsc_params.bit_depth, subsc_params.coded_frames);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 
 	if (inst->codec == V4L2_PIX_FMT_AV1) {

-- 
2.47.3

