Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594992;
	b=RYjFxK8JqwWNsYv3IVAeLOvDII+w9hkSCGARg38EafKDI6SIEJimXBl9LWt5KCb9UbGl
	 CLKNIShg+bvCmZa+Lkw5+ffnouQueodJ82vZu1o3FUd4EJR5BbTTWMWmyioXQRnqeXSAh
	 avYO6FxTouPczqhOFkj/Dq1N4R2UWSre+YlrykxUO94y3U36LfFju9jNzZeg3IJCqi12u
	 IPffNHxmyCHpLuqS7rgf2dotyx3QOTqZYy2shCZzcOjTP+LS3dwaQDIHUi/Ktbyz6pAt4
	 KGwm8fcONV3H3KAsi8XBfa4tx/Rv/gk7NN0Iz/33WBlURWtouDqPJfW6S6KRRyK8n4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=;
	b=4IJlq9E6kHvemb7BohbtmBZvktXLIReGbNYttgtrAHhZFP23ZFvkE8QPhwtz9/glahzu
	 M1nNGihnHF7WcaAzxr4FQMgS9wSWOu1tk7Vr6KK/RY0i2nv9lkzR+qAckniBYENzd7kIG
	 4DAyFhx2H0SHYt6+vZcUtJWUeBV49O0XYKQbnJ95/SnBZvysop5vaUvjcCfH4iSkfxt4u
	 MuYujmd7vrC2YpIAeSKFpISs5TIOH6CCha2IQuf4BWHl1KGh5raQnFBXCX+PvD4sD+p1J
	 izfQAq1JVF6eTpuxBrIqNKZjfGtoDqufV6kwGxKmolmJpHPK1oldK7os4INNQMVQp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inp568mT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dkvo/2qs";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF7A60A5BDF
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF7A60A5BDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=inp568mT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dkvo/2qs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfrix2075048
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=; b=inp568mTQFncJi52
	EIGRwkDV/wrcxNMXeQstt3+dFP5y3X/mrRvg1JNHjeoYfsfdQKdC90lA+2aSQyfU
	uGVAd4QegeeLhdd+XKMGQYt0Uw9CEFJ7sShEn0ZDOFQK1QplcrDhRHHHaaoFHQVn
	Krx0B2lZ+dMvYQPEUMdDzVtZi4NxUoj7G4I3/fWWzjSWYmn9iTAQ+ATYdxNzmmB2
	3aOOrQ/ZvjPgqK7iq76z6osOw2R45F8xtJJ8Dm5gdudi2vrNRU/X23yAfjG3/9Ek
	2WhtJtO+6ifWmTMHMx195Gh1Tcaq3x/CNZUh0SmTiivBwqOwyBsXUsfq1n90DM1k
	7Yu/Yg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a6cn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so433938485a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594990; x=1798199790; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=;
        b=dkvo/2qs0Xis+LWA+6s0DV75dq9mLrOLxFvYiE9AQq+7OWms6z9nkra5bFt9eyvnhI
         OhCDIkvT1kpGnUGL07FUahPrVszWpbYPqB3g7B2YsH/TCBVfsVzb+DlZMFfoJw/hfiD+
         cp7ZjquCdF2TtpawxtI2dRXfkakTyQUqeFivEt+moOf0JPHy6v/OZNH+zYJ4mkh8U6OK
         DjsBjoB48Uln84vQRooLZi8CxkUrpUgRBdVDoV9+Jx6U2JxKMjW3UNV7kjInXrDejGB0
         L755NMsFJP2Lo5XEsDXomS6RTn67ERr6NyH4i4JtyjL4qZX1s11a+2ijPP5GkKsb7044
         er/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594990; x=1798199790;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rwj9r3rRSXWCSqiHThygFa5bTM0EnEWiDvRf3zYQRw=;
        b=zKslcoS7daKBd06X2/AGe3fGfIZwil3+NMD7+O5JIlQ7h8i2Xf1QkWrg1m8aiffQT6
         By+J/bimBnkkkc5sj4iwAtuvLOJM1O0PUqWZwtOi4f+qXDJX1e9lwNZYEulls/ukbddz
         6542ZjaxeY5EdWl3NTxwNOq3Y34WWHqoLoYkXzyzup9PUh33X4pS4F6eyFS4j6sakNwv
         gGMlUpS8Z2kmGEsWQnMVsSYkFhsGahVdc2vCoAGkVKFrzkwD8N1NcuaxbQVHvIFuUdDw
         KtazVXTtd1sIGIiolwIaGd4keZFADrFEy7GoFdRS/B7pK0xdIPHAADL1pGeAmKtiynmj
         gD6Q==
X-Forwarded-Encrypted: i=1; AL+hErGx8/J7xC0J9YZz6p/LcQ8w26YjlCSpNi3dMJfbcb9AqaSyHMDaz5v6JQMSY3VF9cESr1Il822xClfkAuhp@vger.kernel.org
X-Gm-Message-State: AB4q+uGm8MMNKkGZukM41c40sQiqAe5B21+R67W2vrQGOQcMTjKd5owq
	sSah1YOJxSkgwvuAQ4hlyvlCSpOXq8T0o+eXiDhEr/Is77+38OGuIuFkGpGW70E29kGYI4PR+iS
	3Ffv26s8gOjAqqsp81Q8ZHe5JV9Pd+e3TOXuJc82dfMblzJ/k+I2Lk3uWuCNcravxy3N0
X-Gm-Gg: AZFdTZdFlDdzCVXdDofN+V+lRDBVjSoXTjXvklHv1pT3ZM7civ8Okerl7B/oUNLYoJ/
	3l90l1stFcMul1qKnEdAXPajpF6sJlBi9RDIKvsVZnr3GRcGz12MKxSl3I8XTuFLbGbmgqf0PSw
	6Pa6yjfbGxnT4j3+Yz4wqiRyG/e9Nha+syd0Xv9u7sD99bU1RUiCLncvQRm+/xqIrTRhxISYgwx
	/M6s9mhVP00SK3fwd+xJEmT/0evI+bSR13mIdlSSNBRp81nS+cPAUZ7rwLMiC+foQpjyZF9bLNe
	6lOUcR9cQ4nJc/2zrwUT9dYv4PBtI6nesnf8QlAJJXe+V8Ms+mIIxvZSGBvH1whfzU6KouWIvOh
	satGeRhrehkyhTjixUV/yyK6H8nww3SQ2BN6jsW7PA2a7kqLFiQvY2ztKIML0ypnPr2t/8ICM4e
	u2J/vdYcgbwZKiY2NotxYiKgDO7Awrgcfm8Wk4ceTWtaPBpfI5QMR0nCCzbJkrPbl7KK170EYE
X-Received: by 2002:a05:620a:480b:b0:94c:b886:776c with SMTP id af79cd13be357-94f0b74cb97mr997778785a.0.1797594990175;
        Fri, 18 Dec 2026 03:56:30 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:94c:b886:776c with SMTP id af79cd13be357-94f0b74cb97mr997775185a.0.1797594989585;
        Fri, 18 Dec 2026 03:56:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:44 +0200
Subject: [PATCH v2 21/26] media: iris: return dropped Gen1 capture buffers
 to the firmware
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
Message-Id: <20261218-iris-gen1-fixes-v2-21-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1833;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vCUO1s83d/D6xskO08zxe4n52qa9QCyJyG5CqR8MUhc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR88JiKWhbUZHkr/uZzzCVpmCsl8Jl38JnuA1
 XnEpywVO+KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPAAKCRCLPIo+Aiko
 1aAvB/0a1W58IKSBS6HAMXY7QeR2ItWXGgLlP62sV/FCnSqwohXwO3gB0D9vCWx42k73DKGRIwS
 Zagg07VK+0HvxcS7UqpGIasxsXKrg+O0uCLtrDK8QSZPnLA59nYngAnayV94WlSO4/NLnXlqu+9
 9r3tlnb4NPPd3gj5p814rngzZSo6U2ts3iKi4QPhdmUQUsUYd/6aWaMVuEPlZmKzphbGm4RIa1N
 r9J0aQJ21l+EtA40dIGm/sI24nMokzN4XULwWK6i7TOSvCk5okHuwsBFmoTfddTrXxAjAWIOwCX
 SiLv4XQ6Mb/6itsUrn9CK8w8lMyWe58peNjM4NTLkNZnnEtU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXwOX0S64C230o
 s9GhVdaZzwUrHzXs78qyUP/B6i7OuS3kNRtDXvtOPRLosdz1+Zfa6RBurzE4AjCUcrmykrsMz8Z
 w7gptmceTZLsiakTYc7eocPuRSQjh6Hm7LJmGln6F3zI/4l6cEX7wRySVT91tqci2cVfYUcUxnU
 OH1mQJ5ZJEbXkIpmoREgneMsfY3+0W6rvnQdBoBfrbY1Pveji+17oRsBHtt2RGsFB58Xi70SeLV
 kgZ2CTqLPyomvXoyuJudAW4LwZi9jKjIA0Sj5ICFiR5In48LN6sWeVLWAZeHh7RvLlrF3sJiId+
 5Xas9Gert8E3Pc5EuQAA1hRqTKeQz54ygrFEBLpDNMfQqo3TMz0O3foBOgitP8jge31/MzaS96V
 mtbsD7JTCNr9W5utDFMUrdysyeHICZv1qDXR6ejlIkytPEUwPlFrH1zy0pG/4iKJFb56MZ/celZ
 cS0I18PdbUsVeQlqvLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXyspAFrWvxGxA
 fXQ6uOYdMS1PBu3MGdHQJc5YO8s5STle/LMd3kfZMwiNC4+EoBQlcirUsDxLroGoVppgJgzfShE
 rJU2Ysv4mxrmFkrgrrLKW5PSbk1HuQM=
X-Proofpoint-ORIG-GUID: Bm3KQGuPQZW6nGR3E5V7CP4iPSey0-gt
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251f6f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=5hx6T0r98MmSCcsAJV8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: Bm3KQGuPQZW6nGR3E5V7CP4iPSey0-gt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

Gen1 firmware hands back each picture it decodes but does not display,
such as VP9 hidden frames and HEVC pictures with pic_output_flag unset,
in a capture buffer flagged HFI_BUFFERFLAG_DROP_FRAME. The driver
completes it with V4L2_BUF_FLAG_ERROR and no payload. GStreamer drops
these buffers, but FFmpeg outputs each one as a frame, which fails 17
VP9 conformance vectors, among them the superframe, show-existing-frame
and intra-only tests, and HEVC OPFLAG_B and OPFLAG_C.

As done for Gen2, queue these buffers straight back to the firmware
while decoding. Buffers returned during a flush, a resolution change or
a drain still go to the client.

Fixes: b791dcfcba3a ("media: iris: Add handling for corrupt and drop frames")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 5c39260df833..069d7f9deb9e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -478,6 +478,16 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		return;
 	}
 
+	if (inst->domain == DECODER && buf->type == BUF_OUTPUT &&
+	    (hfi_flags & HFI_BUFFERFLAG_DROP_FRAME) &&
+	    !(hfi_flags & HFI_BUFFERFLAG_EOS) && inst->state == IRIS_INST_STREAMING &&
+	    !inst->flush_responses_pending && !iris_drc_pending(inst) &&
+	    !iris_drain_pending(inst)) {
+		if (iris_queue_buffer(inst, buf))
+			goto error;
+		return;
+	}
+
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
 

-- 
2.47.3

