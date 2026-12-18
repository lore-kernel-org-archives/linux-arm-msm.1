Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594999;
	b=IySp4RCiVi+ehzqEXMuYNIImbTiiXNmC/4m9+Nt2aAWBgdnT2V6bGAwncf4rLFW7zmWc
	 TGgRLIvkWniG17k+SvkCm7SD0nSH/387txy9mBsCvBuqUimvZk1zNpK0301N2c6gCUlnu
	 BwDstjW9JdfcnIKohN0qVZeTJ+3rDFLQb69eql6MYFUi20qUZUx6XJ78cbVeWuq4y0LYM
	 EYUrTF0faCYe3Y1Qye66tFDFL9EIdJPGeXafD/i3fi80m2izqJOY1BV+FqJbvWY21cDnJ
	 WZPoEpWx5Pius3LduT+77+4CroDyjbOF9xB1xjOx868IyyKvJPnVTfiGh+i8+ehmyuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=;
	b=QtwUWCXVUxpFGMhEpb3A1j+wrsGyjVBk5kFUmn2C84syAX3HiDS5yAiSkCjIvoZcrNUP
	 UcCyQP5Qz4XDvhCKCNclcas4vUhR8q12uPhCU5+Ym3GGQ9IThzt3ZuO9am486SqHGMwFp
	 M4vdWZ1NCTmzFmZsnuysdEr3h7MHpj/7ZxCpm5Ky1+I9xpUDHEHwhzNHXT2EMfB5DCj9O
	 jT28yJAW6oFDDnipyTSx/C0MeW5MkyK/fLZgexOPZRXK8FvHQcQeQld6Ila7B7h76Ufqg
	 R7Aa1IBjMnVLAmzqrE5J2dBK1MG06OVhDMEELr51y8yFBrHAd8fET3KTmQKEstSrpww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyV8IRyc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgw9nsJF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9A1606C342
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F9A1606C342
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyV8IRyc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgw9nsJF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsRV1523781
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=; b=AyV8IRychJwwQ2V8
	UExOmVynl8ly87KiPxl4eRx3puQqzJf1zbA1UgnIjg/EgVuc8uoiyTTFdaMnFrMS
	9POx6D5MG0JqEWCFK2TM+Z49WD82+GKDrUWNvlAU9Mox9GjPQLQUeSJKwo1aZEaL
	33muwhw7jGxX0DFqkh4niwoD5MRU8xZC1bTm7fiXzqZA8xhQCLXUN/0hDawja7Rz
	Iq1015z0EN405YvxtWiNDKZn3ZHjlSiKKu4zCaN7J3Vjw3XL7nwFminbk9HNSYDV
	pFraKhAeBlwUX3enm2ivzBa55cDfNZJmIZt2cTGWVGdH0rXl1AW4dRzM0fe3y3z/
	/iynDg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5huggj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c92342b0dso271876685a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594997; x=1798199797; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=;
        b=Lgw9nsJFCLwBUVP9/iF3Q/NfYoOnz6fFLAVEyvG6o5NDaEQW3tXVpM2q51s+QQlxk1
         lLvy5t92qB2f2yGGb9FFBwKFy3CxCHqC3kNXYrRbUYI+w5SGN/z+7ZSrYGHmtVxYOU0K
         sUegTY4GEQRLisNvntIXcQwkY7PvYQsOttpTzldsPKStlXpXwUuxn7i68SFijOYDtRGZ
         QgXkd2CSDHkJcrv7Kai1qEnkrvUpFblceJeYYRMj1B3JGBNOYRHBHsKdebQrkF03d2+w
         FGyv4W4K30piG5A3vX9094F6fRq3VAO6KbfiGBKptxmGvsYAsK04uFDV1WXylaaNzF9L
         /gxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594997; x=1798199797;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhAyM/Uq2FiLdqS6Cn5u5q36w52+LC2+NVyE5M35V7g=;
        b=f7ynyZQ4KPixdnysx24ok2qQCtWSVlFYFCs3CzVJIgB59hFGdqofz1T6becXSFof9p
         IT07Fd8msxcHfK9fv0ZiAI08AqWI5IJCo0b44szQznUiw3lFgxrZSQ8RyCNkRaVnvGVj
         28ctlmvINt6+TnzT/AdaWZohubRLglah8m6uqbITZHz1D1QCn6Muz3QW6Bci64fqJwok
         ZGVKiUvna9iU3uovs1s7lXLqIngeFagiTrLDoySPshZCSzDr4QTf+PH0U9mzFK2hu1j3
         L8YMi1cVIqw7yXjg+gazPoCALV2DK+KMr2P29XMJQ9FOUytLY0rHpsvLl0r8Kp1e1jLF
         vj0A==
X-Forwarded-Encrypted: i=1; AL+hErHMC7jl4dPYHaNZdnShx5xK+9SQYKYdtYcR8fr46nrspq22rNr9VGUk42LMYxU06kh2zZOQ3jkZ/K33pUwB@vger.kernel.org
X-Gm-Message-State: AB4q+uEIh3umlVG1SkYwStW8KGdbTUUfVappW58VVae0z0eXx50PgfQs
	59KSs6DdwgCyFkQIEQ9iUCm0Y5lKUUrExDEIl7WJJZ+FA/5bl8B3R4GxDEXYwbV+F80LIgUqyJF
	fwNTGVKbKsfIvZ/JVpvDXOyw3i6w/8Xix7x2L5UO4ovqJDiQtP0NtAimtBlD0IoaLi6S+
X-Gm-Gg: AZFdTZc2Mr68w2RrL/b9h/d77bb2A8rS0YO3Hvl7XN5xUL/1Sm/cKaj/LOK3NemESNI
	shomRHCDxNTSbzFoHIBV2n9jhyHZFjJyjQc6IuoIjUMWtk5kjEDbFR7ADjsXU5d9UZXrP70lVJL
	EBqV2faTOGIXpJDDh9OeOBTY45HOPUgDtcsE5KT4B8mKE0PgE0Hqm2kztTYLw9g2H88jS6DoF2S
	lndf5gNiNkjeR4b6Q+kOUMQLTsAs7kZeds6LZJVIJjzVVkoYwiymeLg/yMa+ZVwvrYsV5CZVwSU
	4+cyPe8jPYVK0UUvA7Jux4qC+ZLMpUCWRdU+QSPSBMEPXolA4lvM4GJeGz8alkJ5NQYzZAfPj5f
	27KSOcEbO3WPnXp8PT1dxol5205jhJNdu5RN/umxzvBSF/oe8G0b3Q8kwXp6NE6tyu6faEpdDna
	xWa8CT5DnIA5MGmymWlB+KAkr2JFWDEiGvrLet6ymyF+E7ueQ/rxPU0qhv+tu7+w9FReEc86Vt
X-Received: by 2002:a05:620a:4116:b0:94c:b888:fdb7 with SMTP id af79cd13be357-94f124d799fmr1017756685a.61.1797594997476;
        Fri, 18 Dec 2026 03:56:37 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:94c:b888:fdb7 with SMTP id af79cd13be357-94f124d799fmr1017754185a.61.1797594996903;
        Fri, 18 Dec 2026 03:56:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:48 +0200
Subject: [PATCH v2 25/26] media: iris: ignore Gen1 flush returns that carry
 no buffer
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
Message-Id: <20261218-iris-gen1-fixes-v2-25-5eaaf1d8b652@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uDP211mkP4o5vuho8aetkxmwDhRdI6felG4KZ4SoMII=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR8+BJuCrtnEGz5c6cjw+w6BlcGWC5ea6SL/D
 w5kurv7ikaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfPgAKCRCLPIo+Aiko
 1RdpB/40/iCGodLqGw5yb087f5npr3C65XFkCCsNRdMIq819xUR/j1nBgw3XaGme+JU6hXcGeLr
 5qnQ7OZYXsB4OuRSCxApKWiIHWA0iZMrPpYa7XP6SoGqHilWD1NqFzbjjnS0NtuvMqJ1njUMypU
 zf7piUZ/HhBYwfxyf6OWPP6X/EGFb1gwT6Y4Pn96mujXBOaedapV0391xVqcgsjbGYSZw+YBuMS
 nYB229e/2fBiWa/VsAb1GG3FsmaSeW7Bg/qod0EiLAUnOBKYuqaHdMgUilGfJuqPSXj+KbQqJEm
 y0SxtE862bVq18aFSvxbV2FKmXtSZ+WX9N5iAZV4okwAGW0/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f76 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=hJGSUtoe9r1DIYRHtv8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: bGu-lsjEynh20KSppbW5cyJ74uprr2s7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzGr4UBz/oElu
 cIJMTqk+Aauu+aWhev7NVU7fETorex2UW1w7lf2+6tVyPuR+j0wpMevjY0u+pjxhpcwVSddsUPk
 y6ux9eS1ROSYxm/wp9CPJzIU4tT1UXOx92bNwQA6DD9CGUZMIMWWbL6jOzw9ch3KhUGsyl8XsYo
 eZoC04tP6R3qOY7cif3iJRBGoWhzZilFHHgUDJ8aUhJ+NACUzDy+pqZP8sNHTea850E0k9ZdPF/
 Twn+sWE7aJFZXF6ajInbotViEE8x95s5RTMRswXo+Ji1QSnuL4JLoKhHDWqWemzL68okvRm1aiz
 tKRqS5+5PXbTQPZ2YkLKF5WwIiGkH6U1E0w3qV5teyGS2lc0JbridOvHKHHpXUNNEVUj+DIXZJw
 fncXdBjKQwLtFCNYoQWpYFE9F/SD5JWvVS8BFOusf3nL+M1xV/BbI34NdONVx35UVVCpwE6xE6M
 IsNpduUT6TpnzEJvXsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXwUTa1rmJLr43
 tVckua+zqEgfnjrDFzJEQl6TXV5S9SRaf4s6TxdGLSLRqw1xZgvUuhLS2IiT/GaaY3q403tEk/5
 h3T4SGHIpfv0Ht0/idu2FP414+8FeHA=
X-Proofpoint-GUID: bGu-lsjEynh20KSppbW5cyJ74uprr2s7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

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
index 069d7f9deb9e..e08da01b0958 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -437,6 +437,10 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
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

