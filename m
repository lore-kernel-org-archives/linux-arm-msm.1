Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462912;
	b=papq3cKJPkQors0LV/4ER22YRqJ3/zxOwqzux/OTrfkuSXtyyuGx2Injefn6JjyjUHr6
	 VRinloFJjoecDuS9NXjCuoJFXInEHZmPsaqkrPP2KbkawkhD141giM5r7mkFbjqdznaZd
	 IXnHi424mwAd+qEUvW/SKdgy55SKxivRSl63TWgitPWMoLb5EMyK9O4ye/U6yYIU7n5cP
	 L8+5IzQWLI57lirn/393yAJE6zy1L637FVOS2s4ATH4CyymusZ/bkDvUmmDrWADEZnL5M
	 x2m8d6QkTd82oBGc/ro0hSTfIO0AmJ37ulTm7PU84JN/NkNfuFVnmR7aBIOftBqn5hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KgCE6HdjvCXel/WHPHsM0yckeKovazJSKoQZBI0AmMs=;
	b=GEnSgBRRGU/gwt7PKvGKjvFFkGGM42V9qAxvUsXT/cRte5XWygXYmL2Y4yqtZ1jT+aR1
	 I4hBM5VYop5HYxgujqqkikKUWQ7waZ/qzUJptl0o9VVLz3MZbXlK3+308B4jG0FPRUDTk
	 rWCX5HIz7H9pmlpJb5nlOMrZ2XQYyLYyCTRAEkGfupjmwdTiHbzId+DZk3oh02qvAPtmI
	 pPdDT6Qgiq6AFzf563yWhq1Y3kbYFFmWVfXBmcQD/AGUoazm26kkGtwzznjii7vWfJUjb
	 3YzmiQfGQjZvmHsZL22l3bKBfP4o+N2bJ28/40Dze1xlOiGdzvYs4ZkFGCidNRRM37w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBQPPcgQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUL2plfD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A139E606A685
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A139E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBQPPcgQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUL2plfD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6ZGC854766
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KgCE6HdjvCXel/WHPHsM0yckeKovazJSKoQZBI0AmMs=; b=nBQPPcgQTgP5/Oa0
	lQCzbA6hbrd9hgZUL6IQkD/avmEyVGLHCbvII8JBWLRUYP0z5lwArZd2RjRl0R00
	b+0886zjixH/Pt8dXjvU9G31u2WFt/el3JrRDbilOlHRx5uAj4Ta583C1RZYMQui
	G2h3aC2CLF7kD2mWuCvRiCAGIVYTZmStdDQJr9l6lSx0FUttH9po47EQZRJ0b8Ui
	MA5hPAAmN9e5ewgg2ZWb3w9RvszuaKKvgfBB8wHvHbKfzjGuzV6A8PBCfeNfOXgu
	8uFu/ZiIylpPuRxT68bN/lC+w2DyTFQzWV7XEwy0aS2t6Lai8rH4VL1+BNhex2+H
	re7Z0Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhe1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so38934785a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462910; x=1798067710; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KgCE6HdjvCXel/WHPHsM0yckeKovazJSKoQZBI0AmMs=;
        b=QUL2plfDMMs86Z8SM83AE7q73ja68m2oAP2aYvCGrBZzmOoN7hirH1193TRDJBnPMq
         K75LwhB9XKzAGx871707WU0NmmS2RhwtnK8d08v7etU4ePeUkIKYGDr2qfy4ooyKd5sX
         Z/8Kqd9Rc7BfhOPvX3Df+8ZCvSBFvbNceeh55h0OobAv+yr6kloVOIt4DypfQhsEXvpv
         gNJmkaSB5SNOm0cGnSPKORysJMZ/vVVSRvZjcbNhpXJTSkFsvt7q98u2PXhXzj2SjSbD
         xGJ/YonAcZs9YzBQXb23XFk+repBRBef3RNfUf+At+h/ekfRTqnnm7orWHZ5Te1L4Ebg
         X27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462910; x=1798067710;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KgCE6HdjvCXel/WHPHsM0yckeKovazJSKoQZBI0AmMs=;
        b=ZBJBfkhcJNzB5zcLI2WToo9Cid8FhsbnWXTo53Q7joDmBDfFobsd6qYjXUIm82Rxa9
         aJkNqZXNb3lnhRWkzC/MJdlzHfuElxM1/apOPrWHnZ8nmal4w40GWZGj1w7jDnsFB1lz
         Qka1qTdir+i2oIxkCgnEu2l45qBAbwGk7kgSx2Sf+n4O6Z/MzDmAzbK3YXKNb3z+U2Jn
         gQXkXiVFHlpyssWQt2AVEYg0dHd12YVCo1aMeIIA84xnBrAF2YliGx3rdTYEZDDoEKlX
         srkpReyUdAlRyIM7jTBMNw7I0UA8MJEiPtiFrUYnMM1T8EUhohevKYkI2IQmZCSVOlil
         Nfxg==
X-Forwarded-Encrypted: i=1; AL+hErHihoBCKy/D8L3vPP0DlJTQ86PQkGi+vrpLLzWSUmAn9kza4JFLkptPuwA1IR2Vob3IRhA50YcYqUCD86bt@vger.kernel.org
X-Gm-Message-State: AB4q+uGy6zzJI0mq1MS4NRF/JEGvc20va8pbrL/Q7qpcza5Xmb9dD8+m
	JmaSaV2SWNDXk2m08S0465MJngoq7743vEsGkBdV/POco40zuqacOy++jh5XyUswFf/Yxvp4zto
	hHrtfyi37HJU4pOXFcmTBQqY6et+S93Qy+JKGy/Fc412CFbUtImlrVBvfcAnwi8Nad6SI
X-Gm-Gg: AZFdTZdm9EVZHHFiJzgDOwTDTunm8kLimGGn6N/VG8UjZ3KB93AVUADeAaBog7Sts+p
	84dHJMIXXjCU58Shg5iY9dgMvcpRSF4HdSn4AtjHxWhd2QI9vedIYIlYFr2R4EFkf0E3XiMtFQv
	/K1tnYFtEXqV650nS6LXL42A3WfdDWOYmE1weF7DxgC3UQ8wMr/7u28iJoGnTzjZ09/HJpzdNGM
	GC1vXjfuER6F7+2coUkWGHkRmPsWtknMty4H63DgYSMA8YMWbKQdMNHlStb8yLZTegOxpHT7nZd
	1/W+8Y/hZ5zqj1bj8JWh5B6xYqxBnMAGYkE/fn+kZTOBkWysqlL91S/MWHmcljHvPdAeSnBXc7M
	NY7cG946cgNCqUzOqDXxTu4dSaXO16Vf4eJNQmzzNbuW5TEAmkp+rPw85XLJz7QZG5g+qIdR6ST
	sND1gOf6Bdgkh0ctiOgVeWBZL7/qjYtj96VNbbsvudL1v0Y30WwEHAY4gd+5YXAKRHi1X0wY27
X-Received: by 2002:a05:620a:28ce:b0:93e:f0b9:505a with SMTP id af79cd13be357-94d4879eb44mr826179185a.58.1797462909743;
        Wed, 16 Dec 2026 15:15:09 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:93e:f0b9:505a with SMTP id af79cd13be357-94d4879eb44mr826171885a.58.1797462909100;
        Wed, 16 Dec 2026 15:15:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:33 +0200
Subject: [PATCH 02/27] media: iris: defer Gen2 decoder capture set-up until
 the first sequence change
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
Message-Id: <20261217-iris-gen1-fixes-v1-2-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7085;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=OF6wTRnEQkKeGHiBjxjsexgifEKXn/dDqB3hYpQ76b0=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydLzi5/imIoHSzJQ52b7rThm8f1ZQNDXu0tFI9ZZV2
 4UqpuZ2MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAi1ws4GKZxfN7SEeHtE1S+
 5AOfmP65Gd73go5fkda98ZxZ6YahoVmo5imtd09k/EKTrJpdVnZKbnQ6/25Le7FITlmHj7Zr5qS
 4JsNM56PFF5nCp6QLRxbZTP95yjtrifbMdz57ss2WNxkn68zpdvawidft/Kdg93NV5kKlMxUO/0
 uLGAvvNDhcDjzpllbx1L9dgunGmZe5DabON1fGHeRv3MV7Q5T1se5X81kJhxubf77qs1FYomFtu
 UbpjsS23OPdT81fOwQrznl/507UnhcRh8tOfdqglybCfVb3+UHhs+m+ySe0rQ9O6f7XN/evhEEJ
 a0LhK4ldnA7/L3oFv+RxNWlfonTd4cA1+euX7rM7PfcCAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: NkPHhxYVHuIklwY3MyGYnNSTuVAcK2hz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7vBhR57sjEPf
 uHJzw99GatStZ/ImP9kI9E5n0SQ0/10/tYF+NyG7iP8lW4b0axgj87T8qBOFtemHBWHW6v5eyNd
 WMvSR/zKZL9aZdG/sztmjOoGgxHcDOk=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b7e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VoM6XmOkzUtmpHbIHDsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX6q/dCQpzRPB+
 aAjflECyef7uqwSAUQ91mN/Nq0BC15yXhAyL8d0FgRDi4Vu3J9ogWoaLxmAbZOFNTGcvf5etT85
 02FkDJlqQKAqVYDsc4ucr0OPn9tY0prWpAG9t4q606IdWWHuDN5G6Pas+34VYR7WH0pe5/F80NL
 VrcwEiEWHMIiwJKHwzdZzO87lPn1ht8T9O4Tei79V6d36k0ZBVchFTjjoGxcJJOLvEyD4ARKVdT
 kxRXNfC7KMZv8ybptyi3jok4fN4PCXXJulqCO+QyzILjxIJeNZCKbLIlFgZV9YK4Qmse/qveCnv
 e1GXLfxcbS5mMol/cIJ1o0PkfIaTCNSKTjMeQtfBqITmDmCN43EoamezVi0wW+bjLCLUu47V6NH
 NLUnTEIOQ4K9rs6t4ZtI/BISOhHdZljeN+zNFc8JbdnFrx1TIt28yEFWjihwKTbfgT22nEzxndt
 KFQWjLD3iNZaLNuVhzw==
X-Proofpoint-ORIG-GUID: NkPHhxYVHuIklwY3MyGYnNSTuVAcK2hz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

FFmpeg starts streaming on the capture queue right after queueing the
first bitstream buffer, before the firmware has parsed the stream. The
driver then configures the raw port and queues the DPBs from the
defaults, racing the firmware's own parsing of the first sequence.
Depending on which side wins, the firmware either fails the session
with a fatal error straight away, or pauses both ports on the sequence
it parsed, which the driver turns into a resolution change: a source
change event plus an empty capture buffer marked LAST. FFmpeg sees the
same format it already set, takes that buffer as the end of the stream
and stops after a frame or two. On SC7280 this breaks most of the H.264
conformance vectors with FFmpeg and a varying set of HEVC ones.

Gen1 already waits for the first sequence change before setting up the
capture port. Do the same for Gen2. When the sequence change arrives
and the format, crop, colorimetry and buffer count the client set up
still fit, set capture up from the parsed parameters and keep decoding.
Otherwise report a resolution change as before. The coded size is
compared after the S_FMT alignment, as the firmware reports it
unaligned.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  1 +
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 36 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_vdec.c       | 32 +++++++++++--------
 drivers/media/platform/qcom/iris/iris_vdec.h       |  1 +
 4 files changed, 57 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index a43a9d7687ad..73c705e562e1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -1385,6 +1385,7 @@ static struct iris_inst *iris_hfi_gen2_get_instance(void)
 		return NULL;
 
 	out->inst.hfi_session_ops = &iris_hfi_gen2_session_ops;
+	out->inst.defer_capture_setup = true;
 
 	return &out->inst;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee6361e40..e836628f4fec 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -666,19 +666,55 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 }
 
+static bool iris_hfi_gen2_capture_fits(struct iris_inst *inst,
+				       const struct v4l2_pix_format_mplane *old_ip,
+				       const struct v4l2_pix_format_mplane *old_op,
+				       const struct iris_hfi_rect_desc *old_crop)
+{
+	const struct v4l2_pix_format_mplane *ip = &inst->fmt_src->fmt.pix_mp;
+	const struct v4l2_pix_format_mplane *op = &inst->fmt_dst->fmt.pix_mp;
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
+	u32 align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
+
+	return inst->state != IRIS_INST_ERROR &&
+		ALIGN(ip->width, align) == ALIGN(old_ip->width, align) &&
+		ALIGN(ip->height, align) == ALIGN(old_ip->height, align) &&
+		op->pixelformat == old_op->pixelformat &&
+		op->width == old_op->width && op->height == old_op->height &&
+		op->plane_fmt[0].bytesperline == old_op->plane_fmt[0].bytesperline &&
+		op->plane_fmt[0].sizeimage <= old_op->plane_fmt[0].sizeimage &&
+		op->colorspace == old_op->colorspace &&
+		op->xfer_func == old_op->xfer_func &&
+		op->ycbcr_enc == old_op->ycbcr_enc &&
+		op->quantization == old_op->quantization &&
+		inst->crop.left == old_crop->left && inst->crop.top == old_crop->top &&
+		inst->crop.width == old_crop->width && inst->crop.height == old_crop->height &&
+		vb2_get_num_buffers(dst_q) >= inst->buffers[BUF_OUTPUT].min_count;
+}
+
 static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
 					   struct iris_hfi_packet *pkt)
 {
+	struct v4l2_pix_format_mplane old_ip = inst->fmt_src->fmt.pix_mp;
+	struct v4l2_pix_format_mplane old_op = inst->fmt_dst->fmt.pix_mp;
+	struct iris_hfi_rect_desc old_crop = inst->crop;
 	int ret;
 
 	if (pkt->port != HFI_PORT_BITSTREAM)
 		return 0;
 
+	inst->first_ipsc_received = true;
+
 	ret = iris_inst_sub_state_change_drc(inst);
 	if (ret)
 		return ret;
 
 	iris_hfi_gen2_read_input_subcr_params(inst);
+
+	if (inst->capture_setup_pending &&
+	    iris_hfi_gen2_capture_fits(inst, &old_ip, &old_op, &old_crop))
+		return iris_vdec_setup_pending_capture(inst);
+
 	iris_vdec_src_change(inst);
 
 	return 0;
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 71304fceb146..a71724344142 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -475,6 +475,23 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
 	return iris_queue_buffer(inst, buf);
 }
 
+int iris_vdec_setup_pending_capture(struct iris_inst *inst)
+{
+	int ret;
+
+	inst->capture_setup_pending = false;
+
+	ret = iris_vdec_streamon_output(inst);
+	if (ret)
+		return ret;
+
+	ret = iris_queue_internal_deferred_buffers(inst, BUF_DPB);
+	if (ret)
+		return ret;
+
+	return iris_queue_deferred_buffers(inst, BUF_OUTPUT);
+}
+
 int iris_vdec_start_cmd(struct iris_inst *inst)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
@@ -485,19 +502,8 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 	dst_vq = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
 	if (inst->capture_setup_pending &&
-	    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC) {
-		inst->capture_setup_pending = false;
-
-		ret = iris_vdec_streamon_output(inst);
-		if (ret)
-			return ret;
-
-		ret = iris_queue_internal_deferred_buffers(inst, BUF_DPB);
-		if (ret)
-			return ret;
-
-		return iris_queue_deferred_buffers(inst, BUF_OUTPUT);
-	}
+	    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)
+		return iris_vdec_setup_pending_capture(inst);
 
 	if (inst->sub_state & IRIS_INST_SUB_DRC &&
 	    inst->sub_state & IRIS_INST_SUB_DRC_LAST) {
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.h b/drivers/media/platform/qcom/iris/iris_vdec.h
index 5123d2a340e1..ceb0d9133a5c 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.h
+++ b/drivers/media/platform/qcom/iris/iris_vdec.h
@@ -18,6 +18,7 @@ void iris_vdec_src_change(struct iris_inst *inst);
 int iris_vdec_streamon_input(struct iris_inst *inst);
 int iris_vdec_streamon_output(struct iris_inst *inst);
 int iris_vdec_qbuf(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf);
+int iris_vdec_setup_pending_capture(struct iris_inst *inst);
 int iris_vdec_start_cmd(struct iris_inst *inst);
 int iris_vdec_stop_cmd(struct iris_inst *inst);
 

-- 
2.47.3

