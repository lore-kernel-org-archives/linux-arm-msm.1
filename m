Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594965;
	b=olqN9/UcJX9VZi09xt8nkU9Yl+V7kH+KOkEDgvojvMWDgYKzyWvzf1kw6fMnIwpq7ph4
	 XES54PJEuBkDuCxB8OIFptfo2fZ6vOjpIXzPyDqUjSd6ZIDSTD5njC8ANmLb1feRtQXTb
	 SwcAVLo7z5ohgE1wjGI+OzlCTNC2iqLN0MTvG5rBhOip3KzTnFNG1xro9Oecqmkk1Tk/7
	 Iz7H+RXk7GkRWBuEgygJeM0WZ7UnIYwoDtBYQaNoK54Qs2656UzJ4OIK11R+hX1X8YR/U
	 VchtRmdcMAnkgL1HG7nkoISsu/vf6ntd+r+vbCdWyPsuzpuSEyUDgdkr97oXqSx5OOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
	b=MDv8RXSC1usniCPWFoJbm0ZP6ir3DYGJD6OrCAA/pyG0DD/msVE0rYTpksX3A6pGBC37
	 QFQhXaYVQs19nZUl29+6Zh1yH5E7MI1G++WByaSvXsahy9Padfi3l1WEx2ujcBAuLXKpU
	 WtZl+oxpHbQQWoU0nJd+NkQIQSgvUBXfHGfp4lWTO2YD922sFTxQDbWxJnLK9r1LK23la
	 X2MR73ItDlCU7B5tZGV/F7mbOLC9thnURBHvoUZ5miNioD1vnEcar6ryCbivcQD9NUoE8
	 LL+0gYDcJ00L+MpfcB/Tg7rrP0UAtvnrnCZQIHxXpf/K29rYGSpXYi2zQcVegfq/SmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsekbJZT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzJA9GaK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1002B606A68B
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1002B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsekbJZT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzJA9GaK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfk0r3727354
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=; b=OsekbJZTmfRx7hVG
	DXz1WwQqe073y/nBtKnbWWhYIjSlkHi9kKuGQunWowNnJ7fpF+qzpW5YOZjDixVI
	CE84MpqygDfTEItNJQBJLMlpLt4b3CCfEFW3AD4AL2yVh8VenXXjctxgZVZoaFH1
	8EWoZqPobzKqyqv0PkgAfAyBQLa8fe7j2s8ODg6ddwBw4aakIqIl97ajdhDfvXUQ
	ISEpKXNQHO4yYpgKMFcbhPhDIV1Q8+ohKHsJpURl3Iaw28UbZsP0u0FkP4ijmEGZ
	dyNLCneNuWNYnAHNqZj7ILSkp+3EneU2UkMKz0YhvOYISjntXDTgpFpxugBDqu3p
	ur7Mrg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a1g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so339932285a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594963; x=1798199763; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=AzJA9GaKSDTLoetnui40vdJ/mG9BZ+TxG3abdT6G04RBCsb19ahUthbeVqsTRX1Arc
         IDXHirHFBND+q0P4+WTusq4qmLbyJlvlkEyA56Cyf5Z1tci9jgQh7CzQQNsTmrVmbYIR
         4/d7v83RzaI/sC6ksGjYAX8j8RW4dqfGcMQGfX59tZyjz0MVQR5ohXv6a5OsDHPddhnz
         XjXCvMmhQy3NhbmagLgU8g3OU0ehJKVwcnglWUHPytENFCIXxTVodll54IdswbCeHcbS
         yPsoZzd+Z8JwG9vWUow57Wr2Kc/9gS760ldCMQebY9BwdoImKR782MPTb0+it+9dtlE9
         34Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594963; x=1798199763;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=rUl+kWIoO0+YEGmqbQb1sOENAzp1RWc3X559oHfbsdCaGyhynBhzAC0kEEFZ2JbPRq
         YrU3PUpajv9E+jvyB9tXSHtgAQw0jN//XTeuhGYkj9UX+TlR2QrniYzmKpyWLihKJ8Gz
         NDfDYANOvK8JMd96PLuVQI2BXSmUt3Q13h6Zr4fsSqR84nFy4cLqXOWRYzdcUc99RRy2
         tfCXWRCqRnzItWCIJPsRga7ztX9Iz2yVcWJSTSuqn/qgax93Y4ocIUzQ/WSN6Rrav8Ci
         k/zU4Pb6HKHzENC6klh5CGJKlaFBWc7ZKv8sclXxAqu6DTqNZzyK5xPABBnbwv+v3CLx
         GvwQ==
X-Forwarded-Encrypted: i=1; AL+hErFsCqsq/cuuguwKfQcmjlTlhURpkirhuvWRk5S6zBnJEuYN4+7ayoc7lqJXSKeVcWZ2s/UVNwbkjbdAsEhR@vger.kernel.org
X-Gm-Message-State: AB4q+uEOzeI0iYGfDOF1DzuTYiJl65UbSmfaba423UKT6HlnlTMn9i6g
	hBSX8AswD0Gc1DRW+/DwzFIHr8KFh2P2hkZOqAYhcuMSuOj2NI1cL3lHs/0qKxA8kwPCy5/jQU9
	5jjCaLkZzg9L0RrJmF3jJVdKV3E4z3xKW9ZdJ5myCqftDgXRDLRucPESDbvakvg9v2HUr
X-Gm-Gg: AZFdTZdvmXxwEOzbAY2s1eTtJAj02k/NeCi9FVHi17Rm0ubOlFXxlRXYXQAB9B//eIU
	a6ZKhTA8BUqVH5OX0MrwiGll1tKGcvqrH2LBCIpiKWiLLI5LxEkN896DL8DRye/CcJCWA9LtVxc
	70q1eAA6evnoP38Mxv7ezq8qRjRCuWx4pOm69N4d3UPAHiWhMFrm6nEQLczvBge5tY29lScYptC
	VTeYVBVvDU/JgjvVlVs0oDImbCLoUpHeIZ0icrk8UfVBsx3SdxgQe3Dqo9tZOZRy+t8M3m5w7Xv
	miuH+dQRh/DRgRZxB1OIPYQGWO4tRocUo6KXbZRySHDv8YvwpJiPslXJxR4ywreaQWlj8uSgKYc
	dzTXpLT3+nvvZnV1eDOwnBaH0v7uz/2p6RqFjnJSOegpKqIYK/qU6RbbcMLagC3ydWgRnzdn4Ez
	4tYR8qVbSr85H/7DtGHeNTQa+QuGLinvktvT7vhncd5rwFhtJxg/VPUhhdiVuirvVCzwZpOwHQ
X-Received: by 2002:a05:620a:7083:b0:93e:4d74:68fd with SMTP id af79cd13be357-94f12d95310mr950193685a.65.1797594963209;
        Fri, 18 Dec 2026 03:56:03 -0800 (PST)
X-Received: by 2002:a05:620a:7083:b0:93e:4d74:68fd with SMTP id af79cd13be357-94f12d95310mr950190085a.65.1797594962761;
        Fri, 18 Dec 2026 03:56:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:32 +0200
Subject: [PATCH v2 09/26] media: iris: flush the Gen1 decoder before
 stopping the session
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
Message-Id: <20261218-iris-gen1-fixes-v2-9-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2059;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xjffv805ioF8EA1s2ONFDwuymmBeDM2xux0HkoiWMl8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR81fUvaCltCgCdlnX/0kAvN4ijpjVG8tfziM
 SEMiXIOyYuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNQAKCRCLPIo+Aiko
 1R+5CACQmeQA6dbfb3Be8gQR31IY4AeTxThdjtpHVnNYpZVgDsQLzSqHJ3D1E6FshW8k4E6oZkP
 Z9G7Cv1A7Nu5Gs7GgEvz3pismmLf5gogO+zh73iqBAoD/9OA8hCGqDvdX8IuBFfriIk0D9lpJyc
 8lW4ogCicWMlN/cGaPM8muSIDQumj8ODF/brZc4HF2vGqJWGEA9QbYQmWZgcAPMJ9q1mwpRS7Dt
 UiPBclGERyjXoCeK/JZrPapzKymz0OTYut+j5F8Yy6aQNj/NzXDFsqrLwGby+2sl/eRG+sottFS
 j5dKaFcq9PGsCvfJQX2Pg7dbx071U79yF73NkodSppFQ+Oh3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzGsR+xpQuiK2
 5I6UukZtpzX8g2biM+JP5UG0mpDruxqntmR4x2GvyePgLwNWScoPO8Y5QlPfbAA1fHv6C4Ql8KN
 aqyTJ9z+LgGTTLa+T99a81PWZns1yMH08tUyXRnGyLgGQ+NeS+bUGeHDgIpSllK7yE2gcz8H6sD
 FJFhWftuI7nXz2vMvJ3Qf06cZWevPndO/m2Rdd9fKDz4s5V2+/GOxAQL4uuvqUQvnUNSMF6xgzO
 UE1/wM1Gqo0JpvNQasJJ+MP+4dH7BItSJygbpM8GKvhKWYQfSEvTFTsdi3BGwTSPRrAcRuLSDvD
 mxhJKoWLSA1bklCVyDP52+Wntr84Aj3+NBvZNjr7pu7ki6jXuGCb8zvMsQqDzaPNiGMGPx1m5B2
 nthjM/b63q8RKnyV+UeLKSchFmQ5M//HU0YmQ12YANkWGo/dllmuxFsaE/MC5lOxWFUpjs9zZgK
 4x25zuTrk870Jy9iOkw==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f54 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hoHOKMPHEl4vSkfldKcA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: pyF_aRUDVGDRTuvFfL2F8W3sY2uvH4KV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5Zn70T4Zddgv
 qNKMo/awIFsj6ZCKcdn8H1hGBXm3J51/X3nfvo0J0iXYP7v7c0A6flRSgMbeGRC29Tya2YYb8B1
 DQqA8PjhJRnkdlBNGUZlPlBY+YGcLkA=
X-Proofpoint-GUID: pyF_aRUDVGDRTuvFfL2F8W3sY2uvH4KV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

Decoding vp90-2-05-resize.ivf with FFmpeg on RB3 Gen2 crashes the
firmware (Err_Fatal in video_decoder.c) when the client stops
streaming. FFmpeg stops the capture queue first: the driver flushes the
output buffers and the instance drops out of STREAMING. When the output
queue is stopped next, the driver goes straight to SESSION_STOP and
RELEASE_RESOURCES, while the firmware is still holding input buffers.
It returns them in response to STOP and then dies.

Flush everything before stopping the session, as the venus driver does
whenever the output queue is stopped.

Fixes: 11712ce70f8e ("media: iris: implement vb2 streaming ops")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 20b1497e5bba..3b006c7d51c4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -211,6 +211,19 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 				ret = iris_wait_for_session_response(inst, true);
 			}
 		} else if (inst->sub_state & IRIS_INST_SUB_LOAD_RESOURCES) {
+			reinit_completion(&inst->flush_completion);
+
+			flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
+			flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
+			flush_pkt.shdr.session_id = inst->session_id;
+			flush_pkt.flush_type = HFI_FLUSH_ALL;
+
+			ret = iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size);
+			if (!ret) {
+				inst->flush_responses_pending++;
+				iris_wait_for_session_response(inst, true);
+			}
+
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt, HFI_CMD_SESSION_STOP);
 			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);

-- 
2.47.3

