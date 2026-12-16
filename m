Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462941;
	b=PvPtUmi4iQQymBuZa7CalLF/GGkRsKZNYuPydsUtQfvvOpKuIqts1b9a64VCF/B51vWU
	 C9ZY7oJ4rllHVv/KPQFWv9+6QEcQua5TSlw+SeYLisMin8OQr51C1gfTkhmI5Kl6fI8w7
	 3MUkeKrzhDJXVp2FmCt8XxRwZ0T9USYVPf/7rKyn+u2uKoFXbIpC+39mNp/6fBl5pp6aB
	 ZfRGxZWb37RWGXY+imXTi6YZB5HgGl/zjUmwC+fHiz838H2SbY5KbaABQLqYw/7CAHLrn
	 sr7XgnCjoepbXC+A4Ivlp8GalnGNgzat4ut8vPBceHZSq/nl0NKLnPsPGT+cogWIunw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=49agGjz473xv57i+0FGJgR6gRjIdCbOwWpK7QXfmFOc=;
	b=J1xDEq6guYVmPUPmwNMtlmnMrzgf+vSQQjyfcUUT2lJ4rq9yaKk9eQI+Oizy2S0hxshG
	 0ilIqexY0eEZ85nhEHw+KJo83/zpTMWGQSFWXeD4bGchf2SxsAtZTRnL6dYgMh1d1ywwo
	 8h8dv3Dtm0clZGA8mluAtTlNGky/6NeDOca72uta14ziK+GMmUakKrbEnormyTuUJLGXH
	 wzGilp453XoCBQuBo5XlTPwVLTg6l1MumH4th0TI8hOMKdf87PG7KX/U9pAlg4SRI3aRT
	 sBcd4H5z/ldhuxoww55bRXCkMb4/rTMbjNDnS4at1jYPCI+JeTLquTocD4RbJ04twTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T4k/MnZs";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcbBaiJZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A145760A3816
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A145760A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4k/MnZs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcbBaiJZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6jHo2540326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	49agGjz473xv57i+0FGJgR6gRjIdCbOwWpK7QXfmFOc=; b=T4k/MnZsOZvqD3Qd
	8XacyUGimN6uxRyDxdPITRnUxwDuGz+Iotzk67+P5TqHnLS2cLnr6WJ8HXAaMA7e
	OYYskFWKr3OpkmpKsU7sheLiVb1U+pKCrjZqmq7BLC57A9ZsV1Mp5NVQ352But2X
	9UId/dv9CR4RxC1MIlHV/d0v4XeoLGrrsUAZkU0IibbE1qB+d7eAF51pu9JS9gY4
	4hiDWxgr1lIaQzonpOR80W+kooO8wEHumX39BCXf/BYx71xrlFrRFcouHa7zFFFI
	OC7RgFzXpqpWtrksAlKJPo/oTNAf7O9ijqS5BQs3in8m4+fTSXpDzZKMmYC1HiiP
	NZ9Uyg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25em-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so37870785a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462939; x=1798067739; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49agGjz473xv57i+0FGJgR6gRjIdCbOwWpK7QXfmFOc=;
        b=LcbBaiJZmBp2gTEJ03/K620ReLcuvc71ZM3hvEBIhURXkAS68XdQJPVTpkcBFtl3GR
         kLv5FrbReuXNI8R4syBL/DOZ6jqgNISKyQy1PUP4+xTmDXxuifTXGs6gzNj9+7VeZXy2
         +CMYpRPhq3A6CyGMuEMkSfdGVzpTWW/Ax2pyP6qM5zIA94Wir3I6/+F2jKd61q830vHM
         vt3ElY9MPztWuCz155QjGZW0iviMeBZVQsE1zFwtMxMM/ineXiuvcQklQnODJuLJ8ROM
         GCfOBMwExKkgAA9Cnbk6ftkCM+rG0sp1Wd4arZbXe6CYU2XDkUWMvai+0aMnBzZ4q5Kv
         Pg6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462939; x=1798067739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=49agGjz473xv57i+0FGJgR6gRjIdCbOwWpK7QXfmFOc=;
        b=NNbt+uM4q/N+zVOXABjwv1pt2wFlC+b2/++OfOblJmkqDTDRCvxAkkFlpED+v0iv+Y
         TC9ehjq9Y+C1OHLOlNbhPM1qzfaIctRFCM56VFBfJEb48llhVZuUUzRkVGSWBHZjSWcZ
         A8bxpCpU02upV+ftdkGfwY5BvBRhVY5WtOk7HEyonSAjHA1iOuMqRhkK0H3G0bDFtIZb
         uiy0+5Ho6jvjwbJKTsQe8MKmovSmz/EKRnK3l+IAeFVFWTIcXYQ4XFrJDxavPFfaZ6Of
         qYdtu+sqs8k2VevPcsRoTPRmQYa9EVVDZPes0BRl6PrJuAbotbrCpnjc7BcJY71uSCSc
         EgKQ==
X-Forwarded-Encrypted: i=1; AL+hErH3yTJMkEoAhzCKRl//gLslzX5IIFWJ0Ou1r1LR8CIaYNkfpRskgOdbvItwEbyn6EWhPi6r8Nj0D5PUZzKI@vger.kernel.org
X-Gm-Message-State: AB4q+uHiWQFiDnGZOTgVR8ENZULSeHdaiKIn26VHLE6uvq2bwUQHuGND
	5tzdiflgjd5vGYhOkT2Zj3blornTpcQ3jW03HcpvN22qV00fkzBnQ+fH+fWfTysbIQNgXTnHWlR
	QjfRgqQI0JCC6Kiqmb86Kf7zS31utELELioWid1CX/b20ZBhWD34+l/xOfHy8DOr/U1+I
X-Gm-Gg: AZFdTZcwhcwGu+9hBMDWFm2i4PNg6qmFyaicGZcMqnTtvdcdYZcGNi05hqJbkp9S4pT
	DH/Ql7JfR6AJDf4FISDz9e9Mw1WW9fTJJAbg82hjKEct9AqNxK3DzfeoGI6gF/68s3QqLbRCt2C
	sKiAZWjDX7Ea3TQk0azQOsa0chdwlQYG+XHjH5CsMIbI1s9Lshpxsgc1bl/scamRqhFfXo9NNc5
	5ZWX4Pt57vkcjOzxWnJ+ZGlBslITwh47+FlPk9pq3hC+2UQ/7zgMw0DYPbCuPJFwvJwPOKgcDHN
	TNfu4TwZYjx7/DFi26p5i2OM975M2CxOkTmRX4rjjcD+cXJ3ISzkSp/QVCBOrSZAMfN13HRDRL+
	wvKeCvLIQf263Pfq/0YZa1EbGK4AjJS2t/ABr7XozDffU9xVO/rzTWoV/P/9yf/e4wGiS3W0le9
	aCkJl7wRYep0z1+tVE9iSlVUmb8Qs+cde84lewBvFq9wxEgoq9t4zs9pMIMAbFspX9FE+HxbSD
X-Received: by 2002:a05:620a:4096:b0:949:7502:69c with SMTP id af79cd13be357-94edce2892bmr79869885a.73.1797462938861;
        Wed, 16 Dec 2026 15:15:38 -0800 (PST)
X-Received: by 2002:a05:620a:4096:b0:949:7502:69c with SMTP id af79cd13be357-94edce2892bmr79865285a.73.1797462938399;
        Wed, 16 Dec 2026 15:15:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:47 +0200
Subject: [PATCH 16/27] media: iris: don't complete buffers queued before
 streaming starts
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
Message-Id: <20261217-iris-gen1-fixes-v1-16-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1529;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=i8a3Kuk2xXfbLv1fdSgGa0UuFdTdUOcT/ZBwCyWXdHw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxttKpPRtqegdEX3mXRLr61YFwrij4LV7w4se
 E5v6rq+1fqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbQAKCRCLPIo+Aiko
 1RHICACfKhBYNwvC/ABj36vobTs+xob0ShCgUNAJCU4cmUhX704aUoCOpByohJ4Wns+WxGpT7y6
 3FvJ0M7bSLuodWjoziyLWcdw2bA8JDFHMGHb/7lFxuT9PjDNIEMK8R61RB3wzfgc1aEE3ikEkL1
 8pWYabrwlOOz9J0EsqD7gJSo93V3D4hyJJvlP2ivKwd4qUqrUBod0LEVtEgxod/WillJeCEWONg
 yK+guXVwFCuaNQj3+MS3TU26DKlbl3H17+SRsPa3bYx16l2kAt+6ZAJqTysxrXgrzpw+5EAimA4
 pRXJtzGD33lLu6JC/Hhl3OtbBiBSqoOx2XuQXubtOodLqokV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX6Q7NZGEfLOgy
 I1j3D72nIk0LD87Lfr6C8RXZ2xF1mM0T2a/eUsTOOeisHjWaRtFoPPyafE2fKST5W0B/GVn/LRG
 4WxrO+qC3LqA5tybHyM0/YeQ8Vrc2e7zaT/erI9dc9FwvSqDOJm9gHAoGIzN0GEpNzumYsp+w8x
 5xcr9RO7cWObq3RrOteDXLRZDJfdWjdx6h+CIDh/1dGZrtBr0MDQTkyB0rVenrEn02fAFt79Xq0
 5Sb25eO189oFydogE6e9QkuOMNABqeVp3CS0MQtS7caXeVgHR8sE8XD4Um0zXi/3XslKk2y3AIl
 uoQvsOI/LsF3eY11ppkcRfQIby1W7EP8qMh4tkwfY8d5vmou5lb4Dq87UmDo4RRoOPD6mqHYNbR
 k0M3Wy6kaIRASMhnbSoaRFAsmJ6Amm2MGF0dIUuT6y09GAy5hPDKQH7+Fa/2sDnQ0czSWTHH2+Y
 MNLoZjsE77RuCuN3jOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2siQaG2zc3zQ
 hzTCmZNewc7TcDOD+Oz0097ftjYwo7r/w8ofMAobWqltg7g9LuVMP2Q4Mlkn5ANjxxTaDi9u01y
 HRPjBh581zR0JjkpTd8bpkHQaT9jFBw=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b9b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Nl7hDzQt6YNVkS3qEvkA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 9y8T3pCK8xpATbmiLerzxr_QFUP73GaI
X-Proofpoint-GUID: 9y8T3pCK8xpATbmiLerzxr_QFUP73GaI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Starting the capture queue of an interlaced H.264 stream on Gen1
firmware triggers the vb2 warning about a non-empty done list after a
failed start_streaming(). The sequence change has already put the
instance into the error state for the unsupported content, and vb2
hands the buffers queued before STREAMON to buf_queue() just before
calling start_streaming(). buf_queue() completes them with
VB2_BUF_STATE_ERROR, which drivers must not do before streaming has
started: start_streaming() is expected to give them back as QUEUED.

Keep such buffers in the m2m queue, start_streaming() then fails on the
error state and returns them as QUEUED.

Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index ae95bc45f2ef..c5b5cfee938c 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -316,7 +316,10 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 
 	mutex_lock(&inst->lock);
 	if (inst->state == IRIS_INST_ERROR) {
-		ret = -EBUSY;
+		if (vb2_start_streaming_called(vb2->vb2_queue))
+			ret = -EBUSY;
+		else
+			v4l2_m2m_buf_queue(inst->m2m_ctx, vbuf);
 		goto exit;
 	}
 

-- 
2.47.3

