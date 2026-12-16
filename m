Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462938;
	b=ZVUoycyOWwHGkl5JBumAZZL7m8w8m/6ThmsYsdJtPT9VtoHu/9dOgpGn1On7qiiDz5k7
	 bYTvCK8vXjhFqCKYPYp8R+YpZRMPBBm+ouFzx9DEmbuBbEv+0jhLWw2Ls3k3aGR3EoOe0
	 /pRP5JTrCsXsWocmw6umzwKVZ4/Nv8tgdIvHsgBHNkxtJ/nnk3CPbS4NMDxdvBCNxh6Jt
	 EFWkQUep/bBS1ae6vQFp2umqGiUyDN2EK+eUvFrGeHM4sgbPISGur6xkcxpXNNwd9hV5l
	 5qjAVVIM9A/ERm5mPpu90oRDQ2ItY4E9ZXQWFhXdFZIkdZ0SBdq5i+UnZtRNUZpocSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=;
	b=WVni6VuCpMIocBe9kDLXV9xUxeOF+2q5hREUSkUZO1IGx4IlpO9+rEEbSeQ7GUdjp1g2
	 c09PqvyrQh86vpINDbAAEAX4KTJHBg9+uUyUMNrxEP/LMpUri6EHgJg9XTl/zRZNsbwog
	 bGlZWXScgjDfi6+Jem7pc46QyrI4mR4XfhR6DR/PRUa41iiks412a1J2NFcze4Ilss70Q
	 BsZwNNPxw5TMyM3WGoAGZOQL5BlGdt3Yl5rivSd6kRZmcfBpot3rZy9BGfN+0hyagbu1s
	 C+BRd8mrjS+IcPfNjBhWRhv5qem7YMDpGE7KJO1jyqKjJeOKd4aNX0VtiHG4/T+pcTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b6lMTcKd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHsxCPyO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958CC60A260F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958CC60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b6lMTcKd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHsxCPyO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6VDN3467099
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=; b=b6lMTcKdIz7EvM1p
	3FIHiA/Vs9duFo6Cc7Zm8qOy3iEQPHJD7YwRwqGcvsBNL+lDz1XBf3cwkQl6KBxj
	M+hbfvhDcBi595X5Uqs9zkN76F7UPPhNFHn4hU/ybVMs597Hs2nKA0Z8RAOcnfsR
	sT3r+Na8vbfB7t2fP9RWd7q9NUfBBQwSSGQLYT9r7ncN/MvtMgxBiHanKuyjKYlp
	+vu/sNwwVXFnU3B8xMLWh56cLEB4eUD0XMsenhBl5MD0hTy/ct1hmT0JSQGy7reA
	Vy17OUUCN/zAknOtXI/EkMwz1wwxxPKw3P/5ifQkTwJ71QSm5hhPYJ9TsTF5F9e6
	AiknWg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct65c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:36 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9213659143bso1478916d6.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462936; x=1798067736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=;
        b=cHsxCPyO79kJJdQ83rgY0H3B05+5dfC1j2fzCvNU2Ugwk85aTREN0V8ct7bhF0D6XL
         sRkx9t4K+EpA3wMNomDHskDzDRTzpk5nm/R6jS6vmUrX1LsawLHODAAt9BLPOjbFKg40
         zvQ7A8zprWUcX/yYd2NgaY+CRIR710E3yerQ2zaBCNcT3Ec60oMpHrmuar/jvMEgVh3g
         3Cyv7Sy0cppidnV3f88AlKdXLx+AHduZ6/Gn62ljUMlHB8gpSGVaixFg0fwufu1SlyHd
         8RMsR66TfBBjHJIfBrcg3sE6ta9cNB+2c7Pi4/hDbR9pQSKwRR+AKd9RCHBcISrnVZfP
         JZVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462936; x=1798067736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgYOV3eMod9gdA/BdGuD1PEBcERL5o3fOX0/OhRsQWM=;
        b=zjF/V39Feb1GJwN3MbgyeLy4cF1PZv03CjLmneVdNfX9JLOPXQSuuKug3dURmy3GCI
         zRZZmV+0SAMvuOZvsfWH0GZnchzOuaSFtuSaUOUy6AcEiOHtb0x0u8VMCLo2SZTVcKPy
         W96Oe1QdMTHg8+8zfhw2nlJqrrEzETdfnPWi4TEqyzgvHn41eRvhLFKhPK4h/hzM/TgT
         2R7JacRZ8kRJ4rHvU8ih1Xe+dlFS8TdvQLrRRmfXTUjUuN1Uo+WzxrodONFdjIWHODA5
         cRakwCVcsP89DLh+eBUvxicOVIVzlQg9OsKLbYZYvFVNhv/cFivtDASIB5DZyQ4yAmCd
         /17A==
X-Forwarded-Encrypted: i=1; AL+hErExZmPNjB1k3p3YlrSdcB2ihytZxpSjgT4ZiUky+R8arxKQwnIOZAE6FWhc/23M2FbuNmxPfixdTksYkbxI@vger.kernel.org
X-Gm-Message-State: AB4q+uHsOEzSXmkX3gwp1aX2ZHNPkLG72k/YfgzV3uyvhERnvvKBNDcN
	BnoV4ybdbwvo+5Ef6sdZxD3tNwu6u1SQTS1kI/IySQ5USwtfY7vDixC50tN8HHnStLSCmM63tcp
	483/th0qmdumMAUKjqLjlYUojmNW4B/7r+k0nYZpbPKBHZ5Cg8jBDaJB29H60CpV8tX2+
X-Gm-Gg: AZFdTZcMLW1KkjCvyZrfi3g4OLyZgFzk4HDwNshVUVGs6mtr91QH4gFH7qjjvJoYZEs
	kW6U6XLu0PLYeZYKjLS1iKIKLYw/9Acyr5nI1SY8V1OBsCoEfvJ4tn+tm0pfu+bxTn13YpWJP93
	tUqrUd8ohF4gQ/XDxcHOpTBQOEEkfB04xvOIWex9NXXRPZyNf0e9wM9pLij4Iqp2uVnqcug9Dwb
	SN5d7OabOxh2Pj7OX5wwSTOj9FBnYrFyLK4Zh7LqI3PTyzUsucv02b4MmH11ebidjwZsL38exkZ
	nHKrjoLm+WhK+WVPNXVTP81Lf+pSVACxDvqGTquPGiN2l2Om9wVa9sjwNQ/tZTwCAaiUA0MZGsN
	hVl9dQAEBJHWdULMFIPvrvSQR9nw1CiyUlKw7Y0lAt4XblVRnanCZ9q3gk5WArgSUnvmlhWF9+7
	xpCOmr/Zkqb3iX1DQoQ4c4vRfeWqpFijHsuQpPILtwREFj+shyhsJa4J1QQqOELP5dKQUWSQIa
X-Received: by 2002:a05:620a:2801:b0:94a:7c04:631f with SMTP id af79cd13be357-94d8071d66cmr653838885a.58.1797462935954;
        Wed, 16 Dec 2026 15:15:35 -0800 (PST)
X-Received: by 2002:a05:620a:2801:b0:94a:7c04:631f with SMTP id af79cd13be357-94d8071d66cmr653832185a.58.1797462935420;
        Wed, 16 Dec 2026 15:15:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:46 +0200
Subject: [PATCH 15/27] media: iris: fail the queues on content the decoder
 can't handle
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
Message-Id: <20261217-iris-gen1-fixes-v1-15-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2365;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=cBHlQoTL7QfKtBX+RSgFfmT7Du1gK+JZzhL+Bmh7tBY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtsGqiiTB65T1HGZdbVmAGg2+0U9yTGlEFZe
 mLB5NRfDZOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbAAKCRCLPIo+Aiko
 1eLDB/4ueEvkt0x2t8cXGyMIEq8huznGlcT++zftPmIYeoYSvo4M7TEu0v0ru0vSpIjLgh6K0rv
 JknpFRKa2LRs3bY/T8l9gkOxnEmX3X3Gcds/5X0VPAF6UivS5ArRqAZnMr3C2pe+mDBDvzejOgT
 bLjQgrzzeAN86n3yN2CdGPhtk6LXE1Cr5yLpgPr+s0iwLTaMJdX0EXJTya7ApReVdGkAi4/SzkS
 6CqcNYfbDEu3gXyws2rqcNyhEIyudA0iHu8aWiraFVeR5LNgrKRXYv4jBjbX1bsBOzBo4RgzoFD
 964SZOZc+BMCypTrygkLdI8VJQJ1ovUmEdbMCgievsCehCAj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231b99 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=V_pYxTdN2Q6acdh5KlkA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX18v474M9vocY
 XLEUm6rhz8DfdtFC5mI8k/TADMAPoAkc/H6lCluCzKtWf3r8T61+VOjM8khu+PFxOrj5gbYbadc
 NCFXRHiCawFjW7W3olesgwtY58kLqNE=
X-Proofpoint-ORIG-GUID: 9J65zpjLKlNxRpUrNSBIR75Jf4S6qkXK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX5PuIXyHJKdfj
 f0zq+bVhm/eZ+QKVKk8GWZ6BZWT2N6OlePE573dD6hiwlk4PEf9sJBKeqsEHPPjoDDTS3MTBMml
 KfzlLw/PkifKKifUkcDICUfUddqeCiQw6HJ1PLe/s3YcVNM+U2V+/qDo8ox7CXTx3i9nvHe4zzE
 xoe7u8mYi8wpQd333FMmYL/7NpFLtm0bARLyT8J1xUmq618X4VnBaQgppQSJoi2NYYFUOJXJseG
 p4vvVa9AAULERfITnD2HnKa1k9kMf9YBiD7cTmbRL0AFj5KR/dpcYEbE9ue96+JA0e8zko15FNR
 Hc8p8HJYFKv9wiclxPpCYV6WxcmtYWfCA9XQUBKup8oixEZ/kz1Uqr+roQ9K6q8sbVwqoqZdwPo
 EBknxkahVCJj80qvi4DQ14ujFLiRODzU7F8bRhTMryUhJmlWDVmBXKduOFWQJNIl+VHe5DPKuCD
 YH+1bxAPMbnJ0C+vMug==
X-Proofpoint-GUID: 9J65zpjLKlNxRpUrNSBIR75Jf4S6qkXK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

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
index 7d034d71faed..f3a1efeb29d4 100644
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
index fc02e1368860..30a73be9e2de 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -657,6 +657,7 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			subsc_params.bit_depth, subsc_params.coded_frames);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
+		iris_vb2_queue_error(inst);
 	}
 
 	if (inst->codec == V4L2_PIX_FMT_AV1) {

-- 
2.47.3

