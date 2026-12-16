Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462947;
	b=VyfmwjKSHuxEjEoqlECBxXHM54TjF3tddnLDQ8XTGPH9yR4e132oGZuny08QeRxlz2p7
	 6X96elpyeZ/cuGpu4mRcLwVSrlWRhWiyFpaqgbrrwrZm5PCPA4/rXy336znUnPqo0gLB9
	 A/jc+E3qC6E6DbPvUHNmsCyrujb59ZxygwV5KNJp6jZuLlvMglri934wdBWR2P56r0DlX
	 Jmjea+W0sazcMrFiIyn7S0UO5m4HbUaRArptvG5lYfk7VJGg4302bz6ZhcRtIGr45I7XD
	 CjOLaRq45gxye9YAAMqGOlV2mXTv0rCA9MCZK9gz5QwLGjxnxWV8B/bCykBvAxHHkrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7yzKgcFKOIDzehmJKtpvDSURUq1s81N2EhNVJ5hzDJc=;
	b=3BDfCME+IJYWvyx0WWG6TYkecfRl8gpfZ9KtXpz+mkUZz698aw9lvehLO+FjRvDI05dN
	 KIQUx+vm4nNN7Fg3dOtsDq7CpdhcDbXgQ2J/HYMiYeE+TgV4mBWmnUNs6ZI0lBLzj0iEV
	 KMAffA58+EfiEPLMb0v7Law+IsY/M9W6h+AgxIL2b89/HUvyntd2j4F+FuM/1KCwsgwgL
	 jNyzhMMnoPlXUwj/+cjxSWIcCSsSDWsUXwWIdjU/i5Vg96NgmC74GLzUtSEQ9tIK8r5GK
	 aZiAHb/QtUkuFNDQm7QRQwDwWYo0GlXn0VUdiMMrLMVqCsAxvOwL8I1RypoMe0ALudg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdH0dQCk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdBifqEl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89EB60A2605
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89EB60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WdH0dQCk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdBifqEl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6X9T1242261
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7yzKgcFKOIDzehmJKtpvDSURUq1s81N2EhNVJ5hzDJc=; b=WdH0dQCkS9jNyMhj
	piDXg9SJI8ZohvitmW/2hmsooekzD/x1h+QUo86T+jE9QjMXJK4IZ3phD5FLtUQv
	pjcpyfNHdAlAPAWdyV/GS5i+efuUuCjTibyDCL9wj31KW8UxgId0JCG/Y6FwP1po
	QVnqmQZzPi63PW7dqifUhUUPOnQ21MnDM3tTzpepdYkSVRJSrvtA9u9tDR4U7GvU
	dF0j5q2ZLAvES9UmGrVs/eByt7dUbgC0zUGngKEMx2SRWhUPB5IBIS5BOEABZwMB
	V6v8FuxwiWj7ZRmcqW0CBgqY5a3dEhKKaEH07Y1d2dGmvJ+tOREyOCWq4rI1CIA9
	pl2ZkA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsty1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so37882285a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462945; x=1798067745; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7yzKgcFKOIDzehmJKtpvDSURUq1s81N2EhNVJ5hzDJc=;
        b=FdBifqElbDO7kRouyJ4ITS5DwfuVOpKc7ADI83lk8VNlzmr5zcYtzGfOoEM8T5Lbpx
         xGZiVMwq4VyeE8wplw+eUdXXKR0UnTJu8ShsUToduPieO/hU2nv/SK0KQlNttmv/f1Kl
         Q6yBKVDbtQHRBwWE/hSAMAuB2CzjNaKM1Axo7jDX0Gs7k0OfmpGfyi+s+j4bCYXhVzPM
         RKQ4y9aUrhqPDXGK5MCxUPaVeld2tff06DxtE0kMMpocBzeENOJX2ITKI3LwJX1WG494
         F9W+yj2iHY6qEPjhl383/8uauQRlfzHV7lQ2hcRXE+SoLdBlOBBxvveXGJ4fpKnvAvAc
         awCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462945; x=1798067745;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yzKgcFKOIDzehmJKtpvDSURUq1s81N2EhNVJ5hzDJc=;
        b=LncUKzLboAvH6Jk4yhWscVi8HMl6iN277EfS+CAiYA+rHZd1xDq3idvSP8pByIOm+9
         YlZpjfgSTdYH5p8OlmPe6Lfkc56iJDzvtLOuFakhxm7RLw1KBsAQ03OnfVNx+9zvco0+
         XCfoHUZtuwtlvnJ8siTID6A3lFyuzXjKE0hsX0pXoG12R9R++MKHAavOF/+5pknLWRWP
         Nf6nU4RfFNfyT/JjzTFg6sIBg8W+11A7x+mDLeQpasxx1NLny0jl9Zuac2FmkaT5pnuM
         U1TxqIziN1geliM4ftVhJEiTN5XcEXNGjpPENVjAtonnIgqbUcmNgTcCP9Sah4MeHp+r
         AemA==
X-Forwarded-Encrypted: i=1; AL+hErHNZOED7Wbhu6xMor+CmyaiOYiZwxx9Ylzne8mbpzDyTXjLKW9jU+yN33twb8KTQy1hM52bW61woRiNYJ9b@vger.kernel.org
X-Gm-Message-State: AB4q+uHnb4flciIG43TXCTlzgvBckuV9fznfgeTGdueY1mp2uzf+OFOl
	w2Zc96zbhN2lvbZGqNbZi1akJKSoyaxp1s8q8zUWQe0+HEVRyQTd7t1U2PoJJ46l3gVV0jaWClH
	AYPGMA0hmjk/uDHq+DwMj9GOPyy9Gv4onNHnV01f1lnTkH3KbGLhFNQSXyNZNdRdpkZhK
X-Gm-Gg: AZFdTZdlitoaGsvlfhOP7JSV8e9yO3++dSbEQ8hQQgCAFsJwOA3b1fvdlDE8/8YtFCo
	Dp8SQ/+uJ8uunAqS2pm7YBeFl0gNSmj2c/M9YZ3dbnfoifxY6NYWBkwGuFl3EIimdeQ7HVuaOzH
	lRAI1GqnxccYPY6b10kf0IVKElMrjFNU5a17JkGJ6TeCYiFRVSFh+WSZghEVqnd5v46zvqKBZcJ
	lp4mPqmC+2eKxb5aBaENcVq9BMz9DsPJsbty8ziHZHSoRxDIw5c9x81Gcmmc/hN0jMp1LJ5K1da
	U9GnyAMT9egQB1TJr84AOEKwTPB/5Ei7lwewzPRqGktkwkKshHD24ICsvVkzM1iDi+HDsXYAvad
	g+McL3sVti/RSdNXp4AtfiQdoJ78nodBnnGl8IIo5ffikSSrcpMrnsc2l/RHPKCDjLGOO9b9B2h
	EsRp8NtpTPpXHC3XP7hZrJ3hjvoIKepzzsdqBqp81YxKbM3hFdc6PSfYvKZjNuJ96zHYXB3WqX
X-Received: by 2002:a05:620a:a883:20b0:94e:49e3:a01b with SMTP id af79cd13be357-94ed761a54bmr65659385a.5.1797462944869;
        Wed, 16 Dec 2026 15:15:44 -0800 (PST)
X-Received: by 2002:a05:620a:a883:20b0:94e:49e3:a01b with SMTP id af79cd13be357-94ed761a54bmr65653885a.5.1797462944330;
        Wed, 16 Dec 2026 15:15:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:50 +0200
Subject: [PATCH 19/27] media: iris: hold back a Gen2 resolution change
 until the old sequence ends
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
Message-Id: <20261217-iris-gen1-fixes-v1-19-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5082;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KbMXFK6EV6CanAvpSlNNPp0jry7YOo/yGnHl5e+swtU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtvTGxlfRsCrekHTG2GTpwrpHiFqOCGUbWlm
 i0UHhe8F+CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbwAKCRCLPIo+Aiko
 1W22B/0TxXjQpXzjxfzoosEXuiEglA/GQ6fUagzZFZ4nVC7+HlSxDsmmXln0z0m9CsYaocStqLw
 GurLfyWmWtmuUB9rPmV/ClPUC66s30osQM0rOraD8LYuTxlYYbrDnlFzw6P+jqb4LaWm/JSkYIk
 TxncrrFRrUg5F6hgXb1XMO9pzPP4OwfRARykzW9+epVAqt8jEaKbyASFpHj0wyqaM89E+OdpJ54
 PX1B1dxHk5nlX9XqBw7F/veRfetygiZ246Ek+d/CcD7/IJwgvvwu73QBjJJgEaMR+poa07c9klJ
 KrGLQFw6BpQhEK+NgTWJJXe3nVYWBaWdZSZ+B+azSXTflVRa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231ba1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=W5yuNUrLCKzWGy2SXmAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: -0d288sPHvUHYWXNWIRzu4syygWGhk8_
X-Proofpoint-ORIG-GUID: -0d288sPHvUHYWXNWIRzu4syygWGhk8_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX8sYbj45F0qRf
 zQeABqDORJAo4UvvnhW8vcvm86bxkp6yR7W3WPup6J19rAZg8Q4+y7igfRpQIxyBjVyP+sHZerl
 VQH2nJrvarxbey3Rljlt0lTLqCk3eqXr8l49yHLvnB+PkY5PAYE6IuVW/yhdgc0RFisAMcp/GaU
 Sp5NUnXPPoOiMRgScjB0y0kyRIJk1PQZhfhiq1CN4Od04IF2PSJscG31IGZLmXGDK3C2Nmh4wso
 R8Re25wEtjVlhU2f5klJdAnkHBOesvbSE7e6kYBR1g9QBaWwMmHyFKhp+g3E9bUdI/V6f6WjFae
 4u3sJqcjypJ1Af6owX5BkEZBfj5iXt0x0t41hO7DKtvDGD2UnQ9KNWKFJjfnt7MiIkybIUOnxNH
 eBrO0ro0N9B3wcKaGacedptoJ0GscVVgRtf5Z15mUXZeRvE6Mi8Pq1DUz6v11fiV2BSmTWbmaov
 FSu7eZu8pxYIAmUDAwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXy9gqFnKV4Aj7
 qqKL4bs2HPU/iy0JWNM0n/4gXzaVJR2aeNZtPJ/+4mYl9bBoZWuFCQcx7ziNwU+avGoKwNLFA7w
 eq7A1UnVCOr1noyg8hivqbDCf8jd9f8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

FFmpeg hangs on most VP9 resize vectors with Gen2 firmware. iris sends
the source change event as soon as the firmware reports the new
resolution, while the firmware is still returning the frames of the old
sequence. FFmpeg reacts to the event by stopping and restarting the
capture queue before the firmware has sent the buffer that ends the old
sequence. The restart then runs as an ordinary capture start, and the
resolution change is never completed on the firmware side: the decoder
stops producing frames and FFmpeg waits for them forever.

Send the source change event once the firmware ends the old sequence,
when the capture queue is stopped, or straight away if it isn't
streaming. The client then always sees the event together with the LAST
buffer, which is the order the stateful decoder interface describes.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h   |  2 ++
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |  6 +++++
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 27 ++++++++++++++++++++--
 3 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 681d085b6e16..a6104e5278ba 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @src_change_pending: a resolution change waits for the firmware to end the old sequence
  * @retired_dpbs: DPBs returned by the firmware that it may still read as references
  */
 struct iris_inst_hfi_gen2 {
@@ -33,6 +34,7 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	bool				src_change_pending;
 	struct list_head		retired_dpbs;
 };
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 509adc434c2c..f14bceabbffb 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -7,6 +7,7 @@
 
 #include "iris_hfi_gen2.h"
 #include "iris_hfi_gen2_packet.h"
+#include "iris_vdec.h"
 
 #define UNSPECIFIED_COLOR_FORMAT 5
 #define NUM_SYS_INIT_PACKETS 8
@@ -1171,6 +1172,11 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 	if (!ret && V4L2_TYPE_IS_OUTPUT(plane))
 		iris_hfi_gen2_free_retired_dpbs(inst);
 
+	if (V4L2_TYPE_IS_CAPTURE(plane) && inst_hfi_gen2->src_change_pending) {
+		inst_hfi_gen2->src_change_pending = false;
+		iris_vdec_src_change(inst);
+	}
+
 	return ret;
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 30a73be9e2de..07e9811d7d96 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -120,6 +120,23 @@ static int iris_hfi_gen2_get_driver_buffer_flags(struct iris_inst *inst, u32 hfi
 	return driver_flags;
 }
 
+static int iris_hfi_gen2_drc_last(struct iris_inst *inst)
+{
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
+	int ret;
+
+	ret = iris_inst_sub_state_change_drc_last(inst);
+	if (ret)
+		return ret;
+
+	if (inst_hfi_gen2->src_change_pending) {
+		inst_hfi_gen2->src_change_pending = false;
+		iris_vdec_src_change(inst);
+	}
+
+	return 0;
+}
+
 static bool iris_hfi_gen2_validate_packet_payload(struct iris_hfi_packet *pkt)
 {
 	u32 payload_size = 0;
@@ -219,7 +236,7 @@ static int iris_hfi_gen2_handle_session_info(struct iris_inst *inst,
 		break;
 	case HFI_INFO_HFI_FLAG_PSC_LAST:
 		info = "drc last flag";
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		ret = iris_hfi_gen2_drc_last(inst);
 		break;
 	default:
 		info = "unknown";
@@ -361,7 +378,7 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	}
 
 	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_PSC_LAST) {
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		ret = iris_hfi_gen2_drc_last(inst);
 		if (ret)
 			return ret;
 	}
@@ -725,6 +742,12 @@ static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
 	    iris_hfi_gen2_capture_fits(inst, &old_ip, &old_op, &old_crop))
 		return iris_vdec_setup_pending_capture(inst);
 
+	if (inst->sub_state & IRIS_INST_SUB_DRC &&
+	    vb2_is_streaming(v4l2_m2m_get_dst_vq(inst->m2m_ctx))) {
+		to_iris_inst_hfi_gen2(inst)->src_change_pending = true;
+		return 0;
+	}
+
 	iris_vdec_src_change(inst);
 
 	return 0;

-- 
2.47.3

