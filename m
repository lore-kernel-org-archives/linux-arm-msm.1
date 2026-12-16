Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462952;
	b=zPKaem2BXK7a6DAInr/lGIOJUEaUH4irVOIMYNJ1zRbH8lY7UPiSNNtXd0rNfsoiTXOv
	 +JXGhVjOyGaa9RjxQ9Qw+BhDcTQioCXk4wBaqeQLkihdzpDhVxNelmGxWPJESFs1BRyra
	 e20ETQ1CFClEL13kp7JbnbiVwyBDG+6Tp+WCVRHVb71roiWksgx30sW+SpxpbyiROm+fp
	 wA6yby7hMOI3/cUhwzDdCPGf/CsYbWdppoZdPrrxAvICdWRYViz94diciSJrtJHPG77Xw
	 LccXzCPxfYW6XHTIk2Eym4qo/+qTmxtE3Lruv0gLUQMrPfjwvwNB+22POiEgvr9SNXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
	b=yYtapqgWVm/O9oUX+4ui0Ebe8rGECITYj+HKOZ+rw61MbXcCte+5l9e8HsbKJYfPCvoM
	 jAkNa+WtlKp3wqdXUdl23270hZRvj268XDX+HYOdt1Y2CeovnYhrbKzAqRzqHKW7nViLM
	 iOCiZcsETgIBGsf7U80pObrUZrOwWtJjLdJjlUQwwDYiVdwx73kp09Kkck2URLwebgPNS
	 2OOxKgSzug4HrOop/GnCOYXmKY7Joeoi+8If4qci+alWHH94Zo1E5g/eQOpp6fHba7fyP
	 iird1y4pBjt2LfXOtfB8o35OXzjuWwY53tofWo/2Cc0cuT9IVL6c1Zvy/6K+6WbYLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esfwj9EQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIgaJXvd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769DD60A3830
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 769DD60A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esfwj9EQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIgaJXvd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6rZx1242674
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=; b=esfwj9EQPEKC/gaS
	hJBQXFW5cm8IMkagNeWOodUhTLHFIQf5wZUih8KRSLEgG7+g+VlAk44pJrupBqv0
	ekvAgpHjKPov91GlZfNf0cksxInmXepHg2o4T6CM3o/q9lzLwpPmp/Vs3MqJA6BL
	h2JEOb598SmlEAAxDep/YToBsdY0xeOK4Goh4cCJnVWsjPsvbJhxiJ8xFxGsto0f
	QimSuIuZIg4dmRiOq5sgPz6fqTQIAT5z7ND6ncltlrm8JmUVeIisjSi933naA6ty
	8Uw8gaxvNRe4UzClMn0Z+Xm59ju+JAA3NMoEQZmHc1oiZ/wPiJCzTpizPegUakxh
	wBKxWg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsty2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:50 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso26901985a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462950; x=1798067750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
        b=QIgaJXvdjMM5EEDCHtNlTpOI3NxKWWD+1A7ckJFC7SwCM18nsFx5/pahdK6W5ulNyl
         BoGjhnhDM5j/KW8Qn9+cUIB+l53j0P86Myiu327kX2Iv47KKtn6eCadTpgU0wEaNI0bx
         EcTMyPYx47MyxVd14uE3IgtZ2+khC9YIacA5I+U6d8reESlnuqE2C6EVfMTMCh9xtKha
         OszRY41K88TpvM6wFSN9TeKEg7tyv8INomAEjgMFVyJPf8/qtaMUHDY+mMIGNMPPpybT
         dIEA+ifWw3qtaxO89VrNttF5KDVQHI6Q+li0jfxabaDTTXZ4gUoOVatjCQgSugdW5gSL
         bTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462950; x=1798067750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2q/y2qIHnYxQdTLTClLCL4xXy1juNqdmINwFO1xKgw4=;
        b=QOdVs8VvIAfuSmNuZxzbz2r/vCgkxep5/uELtCVRi+7JhFiCIzSzPQl1IsuVq0RORH
         zZv642xd0954yQE6B11mRMeFovAo3X8ltELXwLjMmyBPtdS8OK484fp0GAD3UuwjWY8o
         QVaeWuHIBNlQKo43gDDasVq+J2JDf+FCq9i3izVTeMPw6LEkdlO2j2OjEmFCzq7Rhr3T
         MyqkwpACdzRNeQiY7Weixyi2fvtVwttx7wPR6xskCNXfP2L7OU12c9YwYDfnNFDYA8Qh
         kxAXMg9c7OdE0g+vRVrEp8PdcEzrcXDKL21gddCLZy+qYRqp5MuOIzTkL+1xuFTH4Plu
         A4+w==
X-Forwarded-Encrypted: i=1; AL+hErHOOzX8+otjt9pY21QnKHPRG4XpizlkX3GlgqzbGHe2qRTxH2kE1M88UoMLscKJSln2oY41NCxRxe7elqAs@vger.kernel.org
X-Gm-Message-State: AB4q+uGDLbGs8t8Lzo05QRy/7hu/e74r/1XJfyw26sVRvJYNa0NfsmKJ
	Ep9fm5m9JHDnXxZXHC5cAT/cKbtY7SjnzEXm3l0U58radwfLBIlvhI34i/md5k+bNdrWgK/xRWj
	X/BMHJlA1w8XL1ZRrPDRXwMaglQnm90M/zB/yx4qPRS+7oRiKKwEz4a+1BV74kOhAo1de
X-Gm-Gg: AZFdTZfNfosVwgtohX8L3e628SmTnrslDZA/8IdBw/kldzpYxcUUEu/ZEFX0stc7BpK
	eFElw3Ueb7g9uW/iPnDbxp6ZUSpa78I+NnSzkOB7kQiy3OWvuxw0VsXWIIM3H6jm7Lno5Gvn9w9
	E4WeqkzDLBQcbI5qQ2ZVMQLM3892ce1GD4Gu+SwEIC2rxqOfPNO6Y8wtfNPQgxdfLdx9ESC3IjS
	C4Cz9HdYYj03jBcsdR4sYakaPY5Z+fmYdVx6bYojYJKWivcHHuJ1w6VMDZl1YG8o9ESuAcpex35
	d7aDe/0K/DponQ5mu50GtDesWtUkLPs1i8ShEbiykYvIG6GhnD7KHfy70N95neH2eWqQFBHNN4h
	MElgV37w43gaOA5Uek7Z5/yQgjR895UmdeWBL8SKnR+5lThJtgY6hsXVVq9DjcAwYPZ10ICet8Q
	gwGrpVKFnFT6RVvfW25qYhUs24HUBCe1TlKjMa4sdHFRIJ+INReVq7uc462qXpUVZhrfVTEaA6
X-Received: by 2002:a05:620a:5413:20b0:949:710e:2cdb with SMTP id af79cd13be357-94d4991e679mr596637685a.69.1797462949584;
        Wed, 16 Dec 2026 15:15:49 -0800 (PST)
X-Received: by 2002:a05:620a:5413:20b0:949:710e:2cdb with SMTP id af79cd13be357-94d4991e679mr596632885a.69.1797462949003;
        Wed, 16 Dec 2026 15:15:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:52 +0200
Subject: [PATCH 21/27] media: iris: return dropped Gen1 capture buffers to
 the firmware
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
Message-Id: <20261217-iris-gen1-fixes-v1-21-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1833;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=psJr2D0a87nuNMwnMTTNkoRsPoCA7tIgJSjd9NhfgiQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtxN+bcn2CgBN82tzxE35euKH66OazdDoPJR
 tS6sMy/BTGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbcQAKCRCLPIo+Aiko
 1cJSB/49piGrJgawusMefJ5KKxV6JsLaoFe6uEXjG+l06wzOR2wbM+lPY897EMshdG7wVbJLPw6
 K/XNnHx2KK6RlFrTnFg/WxKcenOcZ/KZIvqWMaPlUjzUY0fUhtX71aJzkz+dvyna4f7pCmlgbrW
 sVU4honYJHMHXK1D2EJa3JbjZpySpsL1vS/lFkizFrqqTge78z/TUC7ZS8HtGEa8rydxBl5Sz6H
 QclVgv/UX6PFpUmHyBi37/6IW/VCQQ2eoF//UaTuU7k7kXOVZZQtOFesLq7/SweAsgriyaXTu8+
 gZSpSsp4xjWWD97uM34r/0U44O0064FsqrmBZLCRcWh7Y/b8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231ba6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=5hx6T0r98MmSCcsAJV8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: EduIzrn2r4Qi9qntndevtvXQj5y0RzBq
X-Proofpoint-ORIG-GUID: EduIzrn2r4Qi9qntndevtvXQj5y0RzBq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+YkdxkNi9El9
 q+W42YLBL7nCEbs3JiRyaEOgI16zUbq9TeHE+y2pbu+V9RZfXJB9TizSuqCm4EWxJO8I3XIe3Y5
 y8zVIWkc4CNZ62NAcJCoQnPueXXjiuh1ErSlBbbX1Sc29zCGT0L6liqIx+AMdwZGbce/RLk5qbT
 ULtVwL2vE5Pg69As2Da6RvCpdhMlAqlYdgg5M4LxdOd8Q/DY3RNiKTpcorOJlJH9YiFnt9hu+48
 xtpOVsPFD0wt1NzsxeOddVSTjD88kXfvw1Es+ZN/D5XuOukdvhwz6UlfnCibfPKzCET4y6XJHqa
 0MqTL075Qn7PEyBeFQ/0ysvRXcna/vSP9FSaE4M3oZyTGrM3/1hfyZWiBW8auKolk9egk84i8Nd
 zwFnM6PhMexr23+0/rbNWx0m+f7D1rJojsRP81kz/ZmB/pXJ2g+vQXNxSamDg8/zCaFfjt/TnI+
 Q/p12VuOhrCNFyEG/UQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX03qdxZ8SOhIl
 vlrDHlp+8DmciG5XDUaKKQSQFKwrVNeJ0mjlVhsQw20t3Fg2ZGXKY8zKYeI8eWM4s8scZySgcDY
 oQ9Ll/XAT/XGusOvfkXZc1meBOGYF/c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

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
index f3a1efeb29d4..c8b6e198a386 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -490,6 +490,16 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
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

