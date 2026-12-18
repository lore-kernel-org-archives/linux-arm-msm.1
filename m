Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598196;
	b=0yDeiNS1kc9JDkQ+6HAG3I45ZhnEX59qwiwk3S65qxubgAo8hafr4G8cnFluLKGZhLJc
	 ZamA+rIo3ktgdEt7PaDsGibygpzuy++emnrYyMbYCODGSGz7q2/H9NUykaND0wcIPlhQh
	 vGaitIaXUYl6E6lRITfJ5vzW8vLsAxhSGgUoGSziIIyNMoIKRk21MlvgLYg6CCvtHYm1C
	 WTd4i6P1e7OkuT+GDylWVMIf1F1ZoWuypTuPRqQKjTwAlRpIHbtCH7r1MAuvFIE2rKT5o
	 n12ZfQnd8uBhjHvls5m8qQRK33wjhTZmRenvMVfH9ETvZR0Qt8oaHXj0jzY+uir189A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rnv4Y9pHH9yglLOLNL5TE89L87QJEorhxlecN1DT0cc=;
	b=Nhn32d0JDThzmLM6QSNJ1ueW+wqZtC7z7BAXajKcOB92Ame/0r2xdSEC05aEyA/R1pki
	 4k9ZKQwylZVJMiOCNOcaQiT+vn/PlwWfXzj5l8KmaoUusCnCjy5fsaKZwrv27gw2l1xZ8
	 A4p0JL5gm0QRbrgZTGOdF0qbVEsuWUpJXqOf+LUbb2xPTV8EAJ4Xh5jBVVRopTwJWo5mx
	 8nZTJS+Pv3LICqt6s2Nu9hWKu/FQRVEwr2Bw49B+TvyU9PnMdaYiR73nKnCVUGYkFmhOp
	 YRrKL+0OPwe+B3nHSO6DYE8XSEnSgsLjd+nVX5ymDAXatwijLeR2kK13pa+PG16rmhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILUArkp9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dprmpj0r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6B4606A6B4
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6B4606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILUArkp9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dprmpj0r
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2Kl3795590
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:49:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rnv4Y9pHH9yglLOLNL5TE89L87QJEorhxlecN1DT0cc=; b=ILUArkp9LT4ve82I
	axbEe21en5XcOnKNQVtQ6WTx1RRFpYtZtQIApjYYV13kREzlEmkwHbyjDgJUkl9x
	jNaeVE0j1CQrGQOJQaOeOz5hmyLGoqI4IcoN7bRpAqbMqj+GNIUhl6NHqocMkinQ
	v6yFd0fgJp+ks1HOMT0soRVE3H9O5o6uHyHHopb8mUDrPMqKs+LYbIGxTZW+kIe+
	BlChvo7ulk/EoWE5hlcSPbLsMtia9RPU1R6TCs/Gr2Itb9Qm0Nml9HP37CHwBUz0
	iLq30cl3gzijkgfR2qHwJxmVHafezbPKZvbZGeXLycsxq8qqeA/f9Rhn29pkA547
	VdAW9Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm314af5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:49:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so455515285a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:49:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598194; x=1798202994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rnv4Y9pHH9yglLOLNL5TE89L87QJEorhxlecN1DT0cc=;
        b=Dprmpj0rZeJvP9nhs3XN+w/o7bhNn+pREvOAmu1WTnWPS4Rw5nKQX1Nif5Tok1qBxg
         bCkaSxMdyn/0RSw14/JCt6nsWu3MIBgcb/wn8RfndV51NoOPB9jKi4YotZtAQ1unU32X
         64a6wPmEpVlnZwZitSdG2Q71i5/j+U+xDsDRCHPTnBREVL8ls25Tw26I/MidKtXiom3f
         vrU2qpyDU2OMGQ9KK0MAKLL6/RyFt2EAZqd8RH5QuaO/on6TRsg56LPj0vdtbQfCCuWZ
         cUW6OgF3zw6QL5WQbIflfm2xOdHaWtYqcOiA+maTLbqS1jcMjpUO1Qaq7a7g7epI3rS4
         ragA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598194; x=1798202994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rnv4Y9pHH9yglLOLNL5TE89L87QJEorhxlecN1DT0cc=;
        b=0eTb7rsl8SWj58Xt6/aPVqfeVb5JVMTymcLRGkamXcJN4xG54tSZ1jNcW9KyGePdk8
         LTAVeCGjLgSjZwd1wZJxSFOUq2ZzSG4jGS6aq+lnptCPWbImFPfyS7H1lEusJfc6FrOO
         SOGAK6Q2WNsKpMytZCl9Tj6aZ2KOJ0g9ea10xiFS5iqmdhh8Ae6zzJnYEYvLKeD8XoKW
         fdmgpKVb7TNyPKf/EIt2uFvQHZ1cxMy6POZUi+tmID/JDNr2JOLcSdJkJ77Vnm8hZhuE
         MyDTb6vArIyRiucj1auSIimEYV9cS5omd8dNkIy6RUVlPABk+BFYW6sU+gEqAYsgN9l5
         KjUg==
X-Forwarded-Encrypted: i=1; AL+hErGhTj7RoNm0doHOeYYeDEsd+0cyZHTJJn4cw2DgLlbs/GOwPBwOtT3gcdgTrOVf7Feit5uV9JRWGeQR2/B1@vger.kernel.org
X-Gm-Message-State: AB4q+uHbZAFlE0BYa78SbQr9u8qJyTAZbFZJyITMUAfrtWQ9GE1SnDAA
	vYhnDf9Yai1Ui+LI+EAgzK4NXTFgavyuHXb7A/yIlkr6WW8Cnfa2mWOvFc65zlHiZ4P/RlffwJG
	YVrAXdXWad0RvVSoa/5+oAInfHoFtvMMuaVGwYKywRhCn5b+wBKENNOyR+aSaAyVbqgCeBwuyTH
	AO
X-Gm-Gg: AZFdTZdODr4KI42FmAMgv1Bvzwg3rVovzH6vjxLlFXAMxx3GwmJSFcIOFMDCEFztQvq
	QV26jsV/TE9b9hIgHMMrhA7zy7uwlH7BM2m1JGXxJ0v/6ssm0vcwS+t3sU56dKdcalOX0RxQAgR
	861DvM991tgRAWpu10FGrloQpuxDLoEyMebj0DkSRcI2/kDz/0CEdzWrxHLqMHFTOy0usVgjejg
	rSoVh0GFzlqfCs8tc4LQI2NaTLczfOS43bcO8bIGhoC3zIiCE868HDhURRZbJat62oqhxNoANmI
	jFqwq5QiganXevCKgghOojibVTArxHAPopXKSik6EfmGBZdWfpOhjlZwJ19M2aEhUuSQ1fpte9U
	05PNLLfb5MuHBw3PiCUgvEjNwZtx4Gr9Y5IBlciISTNOUN8KT3mC4ugVzzZqQLaPGiSLwtmo1WS
	//Gkem2kWjPJvuy76V59EIIxEqcsaLPsN9GBGTyTynsywrsqGNTNuq0lhTQKgBiCQB6MdjBbT4
X-Received: by 2002:a05:620a:2258:20b0:943:faab:aabe with SMTP id af79cd13be357-94f12c9f254mr717452085a.62.1797598193707;
        Fri, 18 Dec 2026 04:49:53 -0800 (PST)
X-Received: by 2002:a05:620a:2258:20b0:943:faab:aabe with SMTP id af79cd13be357-94f12c9f254mr717447985a.62.1797598193192;
        Fri, 18 Dec 2026 04:49:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2637sm2410605e87.26.2026.12.18.04.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:49:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:49:42 +0200
Subject: [PATCH 1/2] media: venus: drop deferred buffers when streaming
 stops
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
Message-Id: <20261218-venus-g-parm-v1-1-17d9e7dda228@oss.qualcomm.com>
References: <20261218-venus-g-parm-v1-0-17d9e7dda228@oss.qualcomm.com>
In-Reply-To: <20261218-venus-g-parm-v1-0-17d9e7dda228@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2180;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Fu8OAEcY0xE8E0e7bgKspU1y9BiAKdM4y/oUn7DOR5k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJSvsiWVH610/yoliVKP6MMvEqCc/4Z6zk4VvC
 Czh9zXiZ4aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUr7AAKCRCLPIo+Aiko
 1Yf9B/9HoP6Gz0uXB+R3HdL1zpE2WMfZd9ezbVGrU8E2ncRohAXb8QFo9GXmNwnGU5yqdnVjWXm
 gnkk3zyfnoSZ4dNgyGySoeLBWNDs7c1BlarVx9+6GF/F3lz20CF51KIDGoAo1X9urMTNdCMLryB
 yE7qQBhn5YFNQWDG/X5Ae3eTfvpvdWNHSipHY96QWpS32WJBax6WzGPiqQyHfjXbZsfrhEqLrjk
 holZiUrCNPKUxKesV4WIs/BHCVeLzjGiKV9WNGpLzN9ULIqvLXclJiBY0co424SaM7BmEsOnHuf
 K1sK8qVV27Q+3sI37H2NojNLluDrZrBcJSoF6mKxeueR5CV3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX6YcEc2qTHHIC
 /fgPzSKYPnnUdwCih7X5LpM7zVFql1SMAehPE0DzaoyiW5PvZZk3SYav3SW/y7K+OPLqZGvbYEK
 koGHh+kAad5hR/rdKQ/TssmGhwzK7q8=
X-Proofpoint-GUID: WkEPSqy_18nc8U0QsIdYqnsbMI6lSkvy
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b252bf2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=GlJi7zvYp-J3dQnTDLsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXy4wgN0me5+GW
 c3QAhbcn7eJyWZ9htx5Bn0mUHQ4itbXiib5K0L+Oy+Wge3KzWAARyZlI6979xoqvj+wLhW+8C1m
 4TNVSPtC8Bd/AM/ZkHN4PeA6RmfZ+1vzzuWHbQLxlMm0H/0Q4uiUvx9MfHdWdOt/XLbxKm4Hv8h
 XbS02YVTeZo72cEu3BooJYWBVO4uwOoSRAiAIMqkl+T/2ovq5FNOYR61HW5chpQEc1i0EN1qCF3
 Z3AcPjkEVlU9U+9W1CAsn1/Bk+AbCZJQSjd9haKMxCCgJCczPTsnyJ2mh34evr6frZbSz+Qfsoo
 pBD7+xoBT5gFylPxcEjonYlMAYXwG86YQEao3/ewTgI2M5RyT5UW/Y3CwO0I/NfqE2+p5eezAFK
 RTeLTs340CBqwUdwjWc/fQCcGHN7f9Z0gyjFGZmmJfLzTWDuNt/CWJ8Ur5UfmL/OJq20wIHktDy
 y/vMJ9B/uoA9uRgybnA==
X-Proofpoint-ORIG-GUID: WkEPSqy_18nc8U0QsIdYqnsbMI6lSkvy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

Stopping the stream leaves inst->delayed_process populated.  Buffers whose
processing was deferred because the firmware still held a reference stay
linked there while venus_helper_vb2_stop_streaming() hands every buffer
back to vb2 with venus_helper_buffers_done(), and the deferred work is
only cancelled much later, in vdec_close().

When delayed_process_buf_func() subsequently runs - it is rescheduled by
venus_helper_release_buf_ref() on every HFI_EVENT_RELEASE_BUFFER_REFERENCE
- it walks that stale list and calls return_buf_error(), which passes a
buffer that is no longer VB2_BUF_STATE_ACTIVE to vb2_buffer_done():

  WARNING: drivers/media/common/videobuf2/videobuf2-core.c:1181 at
           vb2_buffer_done+0x2c0/0x304
  Workqueue: events delayed_process_buf_func
  pc : vb2_buffer_done+0x2c0/0x304
  lr : delayed_process_buf_func+0xd4/0x108

Once the buffers have also been freed, the list nodes themselves are gone
and walking the list oopses in delayed_process_buf_func() instead.  The
streamon_out/streamon_cap check at the top of the work does not help:
stop_streaming clears only the flag of the queue being stopped, so the
work can still run with both flags seen as set.

Empty the deferred list before the buffers are returned.  Both happen
under inst->lock, which the work takes as well, so it can no longer
observe buffers the driver has already given up.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/helpers.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index 59eee3dd9e06..539a03a0aa46 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -1568,6 +1568,8 @@ void venus_helper_vb2_stop_streaming(struct vb2_queue *q)
 		INIT_LIST_HEAD(&inst->registeredbufs);
 	}
 
+	INIT_LIST_HEAD(&inst->delayed_process);
+
 	venus_helper_buffers_done(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE,
 				  VB2_BUF_STATE_ERROR);
 	venus_helper_buffers_done(inst, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE,

-- 
2.47.3

