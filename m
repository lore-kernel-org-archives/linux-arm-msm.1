Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462961;
	b=NoD1ahT/q5duo8VBuh+bhYsx+3qsZMXtjmzqaALLM4/3xsAMxE9syDrZBFLkER1lhk1w
	 oTrn5RgKtkWZWK58ic1V0Wtb63nXfU7omSLSo12arTcNIHCNyA4lQGS4dFotr3h6w+DOz
	 m8tD2tGnGJSKtC6XlhDYJXH7FJwMSEP8AdSNnTh8p/0Hp6SBn4MEJGH3DhFcuJ6yA1ZSa
	 VB/HlZPcuUpgDaQXmYZFsBdLIOUR1ZzwrrMarfJOLy1/Ad8Pk2V5ZYp6/4yFwUcxtqR+N
	 7ULbUfJs20g8Kk7DM2JV4HXetXJkwYhWKh5V/+Kxu7RSs3j3lb0RMt+FhUb3DehFYkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=;
	b=CoPsBn9TT+mzQh0BaiiAClSq+xZMcsKnRcapCfDd8iN8OfP+47ZjhEeWACremOVqZuUv
	 UYPB2bOSag9iIoXXQ4JSHUFbErGRrDQDOQd118/rso1L9cHN4ospoARE5tAfZCB6MzU7c
	 llAMnwngscM2RUW2IQkFvZIT0RKGLfDN4CdCIqknxSRkDs6zScwDNQPAkC+0nvSt0qQYU
	 TggUl9HV+4mFX66gaWA/iGJfLEOf2FT1CsBU5WqSWlvmQu4SB56N8eOscQwadYe7ncNUo
	 1m1KN88gpiIHEIh7mSQDPWO57DF+7viEwD6RSI1b7Rzoe3GUdSSHa9EHmo1ctir65Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9z6n6CM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDIMrC+g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FBB60A261F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FBB60A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9z6n6CM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDIMrC+g
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6oUc2540681
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=; b=R9z6n6CMVennaR/y
	iHzTQNUKfadQBLQWvlScmi4KkdtxUXvi0Pc7gItnIeEUtPBji6jpAVmWSWeDPQ2p
	kfsIUwU6zcllStqdbc78JWBMEXSa9G1ac+Zk6LJTIHJnNIiBHUEbmz6WZ2bCSlAV
	Hzj59NumXwuLTvDJ7dyxP5lvEI0M6Cxs+Q1KEV0uxODkAKYaMwh9LWIVGzzNdn3U
	IGWyH4TQjELl+dMM3HYhS77OLF6f6NYBvilOKQg06g1TUTJhB/CDgYvUbU8onm2z
	kB/mm+LeFb7j/Q/t8Ktrv7937PLj57uNemosZTjpfPFbHGMfCYAdvLF7wwt7gAMn
	PfRAlg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25h1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so37909585a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462959; x=1798067759; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=;
        b=IDIMrC+ghi8tYyKapatsRZXpTOAORhf7gyDlbA2cQ/oohFKQWcU8m4P7zDUvhzldpD
         3gML69gLLx6mD5f0u4g8fuwdZPSfI/1mD+uRn98syDRlWDJpF+LR27tV4VIGfpqqgQC1
         oO+zu6PvdrrfPm0v+RvKmsum0ZteMHac7RpP8tDcxogrLOaA9kW0ql+0bflZFRDtuSiD
         H6FJ7q40lJRdSwifj5iYDVe0A3Me35JE21GuaTr2Rg8c8g68nZlhhRkOQeDCt6ynubVs
         R+xDEWQWKIDOOQcKXYl1WfV1nIfLekDvClejjvggOPDwEwAzKchfKS3YdjeY4KH1uXQU
         fs7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462959; x=1798067759;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vtEpaE8h8X+akG+GY9NQFsYH8D+AgrenQmxs9otXF/o=;
        b=tVkzCiZxrxqnL+TD69bOqWnoty9PKW5RtVmvW9Nvcy5p5LCQDtIXJ8L/xjLga2GVKx
         /vG+5h+R7xsOJK+tcMBcrVB4FTYQo+LJ98H+4h03Go1QumQaJvzY0VAk5Uq8Tx7wtuEf
         dePrZdl+FGch0WqxYxtztsxeuclYx3LdvBX0wibZttDp9CYpfi9jBgSVFz/w7+XvmNwF
         ylq/ytH8yRmOOua9YLKr6HocRUmwAhv9M0deArhCswFPRWMwK6SRV76VZG6ZlUqxSRNz
         iKbQTmSazX5suL8IPc31LcqwvOnVbN+K+ufUjfAc70wUPcwf6tkQY5HTDWhVgShPhMGr
         riZA==
X-Forwarded-Encrypted: i=1; AL+hErH2heTiCcqmu8FOeq8yaMCbLf818t+AZ+brLzaAghw6JCWl1abBKkc3W3qXuGtI8wmFIWBxsFfxD9MMvXCK@vger.kernel.org
X-Gm-Message-State: AB4q+uHx9uzLFfiUf5DsHPL+8mPPudLI1JO5pFqghaxY8I7XJnuSA1WC
	LGjR19Lz0bcVPI9zVrVOUqrQLq6+TOzzUbw2xsfTPQQMkVlyQks52OjY/+zzOopooXdwtUqPjtv
	lsfDCTbK40VwaYB3x5r0kKaRM6v/4ZdLdSWyiN59eihHJSwwMDLbFnxCJRtpQ1sNpXoTC
X-Gm-Gg: AZFdTZeQsYnY2+zsxrXJxFKotgVnRqf7KtRtmMxXIWcahHWW6PPopD6Kxc8c0fYfSnu
	imI2yMbjTYrMpu7dQ3HxdZWZnIIGwjY9t4tfeBLQ9IRGL75APAQbV+aqApEQjnDYyfFVf1HWa8O
	WMqAR9JGFXZY7jAfH4ByBPTMVb2sNBUZYzWzicPVSD8qt9QaYpIvgbOBa23QUmTSbFtWa9MriAi
	nvlHnFRp4ihH9+vvY2khEXM/0g2FlHwBIG574Vh5qHPHrpOE5SzIY8tKtP52RPUoUVCfI7R1fV9
	aALvsPIT7BQXu3mbFq+l7/J3b58Sl9xl4p8p4tQZehpha6CTu4UNZHi2Pn6SD3k2O+jD+y12U3z
	JWDSQ7FWc8ON6471yCj2rci8Pb1LMh/WSgOVbqYq83WqIXoDyz6nGC/Hiie1aFhh0iNAAHMZATk
	mX3egjgqf5e2syJoJrmhK0EvcEUZDIOiLeTCJZixh8WPzCB9vkpumSdtEnWDXKN/AD07/riMXC
X-Received: by 2002:a05:620a:44cf:b0:94a:d495:7e1e with SMTP id af79cd13be357-94edb5bab70mr80923385a.23.1797462958518;
        Wed, 16 Dec 2026 15:15:58 -0800 (PST)
X-Received: by 2002:a05:620a:44cf:b0:94a:d495:7e1e with SMTP id af79cd13be357-94edb5bab70mr80914885a.23.1797462957927;
        Wed, 16 Dec 2026 15:15:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:56 +0200
Subject: [PATCH 25/27] media: iris: ignore Gen1 flush returns that carry no
 buffer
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
Message-Id: <20261217-iris-gen1-fixes-v1-25-8ee658176c5f@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NyvxqsKF2WyyuemsGsaDqh9dPJZ317B5GHNlS+jsRsU=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aydMmH1ogjzctXl+6YW63+q8btAE/90+QTnMeipTcVS
 c9fy76qk9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATCW1h/836++0D60faIfba
 637fSxALYuiP/dzgUDt95bJ6Fiap7y/N86KtG2eXW6bLGYbembXs4r/L9qHHrvUvbv/MFvH04Ow
 17hlLbrQY3LRXyHQM63G4XJHT+2NC6GWPww458es6P9U4/MtcunsLg5C99QM50zOS/1bWajMXGH
 ab6p5zN9u5WtKLfXthSdMP489Tgtw27NY0Pd1bXJnPfUJcsncOUwv7gtP/0sr1pDzm7alsfH3un
 Ep184onmUK/662Edq3+8FtUiiGyomf/mt6Ji8snpRtXa03ZvU3czI7lkj77v4U+L6YzX3/qphyz
 04Errau+QuSS2s24W61/JlrEv7zG+XS+TDGvff/G6pYkAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2fmk9vpB6V6O
 fbJ6U5bbpsPna1sJ2czfRB7Lxlw0K1N7+Go7zoObrQIsQhAguO94azOoX6O11Wo8jHlrZdGYUaY
 MduydJ1lxMHiE5DL01DnljEmAmOMPKoyYfl7tZoaFZ7zWMF1/H0UpllmbNHnsSH0v0ifKKcUdkM
 k3Mgxrh4+yWjfqiIp6RMgcYL1tx8Adec/JWgaB6Xmq2itMM1xqzc9OdmfyTbpdksNiVZirU6f/Q
 FlXGvbI5fT10f+Fqu5oxMjowC5JaQxijgv3u3fSMgN2zB/T8KrYbUexJkD/V1/DBVC59GnqIVdY
 stPoL3GcxsgpoavHpXZk82o5cgZGB3pmNER8rHQbJKg8643tqieo2Usal9Kv22Tz+zL/T8DGbr1
 BUAj75ZpN5Kh47EbLkAaJHkNOfcDQV73IFYamLd4JTq6Px/58AkDGtzgYZNiTHD2VjdsBBSl6Gf
 oFpPQRTM6WsS3TLL1Xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX8iZtVFhE+S7X
 B0ihRm39WF/+vZRgny5f//cnaAZI25dRwRIt1YHuyvOCsRQlZOCwZHuoNdk5tUqb1suy0xgqgif
 LhYXREgvBU8QqaUCZgUQSRWrPt7uvjA=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231baf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=hJGSUtoe9r1DIYRHtv8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: y_eKDSYICqSPMmSqmFfvg-nor0X2LGDm
X-Proofpoint-GUID: y_eKDSYICqSPMmSqmFfvg-nor0X2LGDm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

When the Gen1 firmware is flushed while it holds a decoded frame but no
capture buffer, it returns the frame with a zero buffer address. iris
finds no matching buffer and moves the instance to the error state, so
the teardown fails with "error in ftb done". There is nothing to
complete for such a return; ignore it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index c8b6e198a386..256bf720cf06 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -451,6 +451,10 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 		iris_inst_sub_state_change_drain_last(inst);
 	}
 
+	/* the firmware returns frames it had no buffer for when flushed */
+	if (inst->domain == DECODER && !uncom_pkt->packet_buffer && inst->flush_responses_pending)
+		return;
+
 	if (iris_split_mode_enabled(inst) && inst->domain == DECODER &&
 	    uncom_pkt->stream_id == 0) {
 		buffers = &inst->buffers[BUF_DPB];

-- 
2.47.3

