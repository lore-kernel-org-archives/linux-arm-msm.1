Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462944;
	b=WisdjfVXelH12LlS76+A86IK4xjEg4G1Aipy/DR+/7dVmEXVIcjFdwSWyv0S8ajbevSe
	 701mFspIzfKPzmzs29LA/mdHWuHOq/GmSriSjhcjPHVLAfxLcHQ23xvPqSq4/4QQb27Iq
	 I8ajqhYJb98ooBcEv2eotOQwJn9XeX1uBqhoIERxbw2vBj5Cgy5RH2fzi83tTkaKc1aFp
	 k5DECROkl6G5xsGJsVfq10yC7fSxn59dK+yGXv2lQlmj7fTNaHAkAVlcwDZBfn10jWFq/
	 gCEr8vDGKrUwp13rEwLfVGnrV5GaeWzmzvVpP7dnu8xJ3tAqAw9YLNGkpNhvqdMO+AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462944;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wZq9eKwb156airb0zbOt8brB1FH8wOUga8FuUGFoQTo=;
	b=YQbvzUjsqF7b/MeLeRsqMkJs0zJU+l7QXfoAOSYS/KlhrIIxu96AQHtBuAEeUZRFjEbE
	 7FcnTIlf+UUFXt21bUU0dYbF6miG1JUjoosSCxf7VGiCoyv7/c0feknqazjwVZ97GJHDV
	 pF4DVOsjUZ7XFFsD9+3sAeSqg8lSBewjjsXjpee6FohDE4Ysh5u7N/J9Ux4bLJYIScKBq
	 sX3F4TnTaA6e9KeLReEAHjY0szVJy/4T6/1NeioVWEPa649eqQb+87B9kKUcHMoVIjX5W
	 xkfltlJHn/oQBGadHkznlbXv5LVe9EcXnMt4rXV9RTlHlHEUzBWh5jc3gT08Vl2GH/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dfpqwct6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=feyuJyct;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F776606A6AE
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F776606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dfpqwct6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=feyuJyct
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6X9e3467129
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wZq9eKwb156airb0zbOt8brB1FH8wOUga8FuUGFoQTo=; b=dfpqwct6X9UaPHcy
	/sROvWEmgPYqABLOBzOn8F9E9YPG0Z1eYK4vPWYrhx9Fg8eiIlemo4z7Ux/lmBgw
	Gnhc9RzeuHGt2Ff6tRWV+kWSS2AX9i3Zg/BaTYMChXDNK7KSJbX3pFP0FpRgaZRH
	z1nGPxwG2FW7+SwIRFrjHELRW2d1l+QneIWEPfoBA96vidJ1JAZQjYS21aYkUx2O
	L6n/uuIwhYXyN+jDNPtgUgf1koKSFRnICAfIZ04DadQI/tp5t8+Eke0DYXkRiaVL
	+cIG8L/5nDw3PccFdmBBUCbhxMQ7un4nYEy4KDmA14la/EumhbQuy8zNzB03XQLR
	22pOmQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct65q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so22680185a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462942; x=1798067742; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wZq9eKwb156airb0zbOt8brB1FH8wOUga8FuUGFoQTo=;
        b=feyuJyctaKeTJ0tUsk1UNyIqmTGw2EQ5/upTpGBs0JpZhzoykILNNMprRaNNIa5w1Q
         pgNPM7d7kjeaFbkgj0F4Jxn4un6DPkltqGZdMwU9D1w00n/Tnbso0x/WnEwLKuZBw6ZQ
         rOft6Hl/Rf66OpWA2nKAz0mQeBQIux05eHmoJ5vSTQKT45vCchbJqtkLmXha3H9/9Qre
         eQVyD2xZCBfUkqTbiSplHmxmXhVsgGivtUE+BxoR1w5lmIrp/1LMdGUhO3j+A+SNscUw
         IQ45xlEUQglvihjGck7uBCHQiw4YXyrIZfHy6pq1hY73/1S+jKPvIPZsiE7aSXK6BHko
         hqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462942; x=1798067742;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wZq9eKwb156airb0zbOt8brB1FH8wOUga8FuUGFoQTo=;
        b=h0fiEdD5V9Ngr0qnuVBWa8c30gcJY/xrowJc5K2frH4XdaLhlCKxGFAYlrMlY+cVZZ
         RCRDN96yrgOEYPJrdpQH17JWhLLs9uW3BiA6H4AMjBR5IDihcUITu9H63QclvXZFqMeV
         C64xYzF16sthtkhhiJKbled9EEWumYN2VzM3nlD3JnOhAAaP64f3eXyPq2gp1yon1W4z
         Wx2Z/JFlZIGovJst37W/bnmy6yBm5cjUZ+5B0ne6F1J5nUTbac0s9hVeHeJsyIG7mZ7X
         SjY7DXQ46clXPg8FMcdQQAtGpSXczIbCD74QwgVX6wBPaQyXrojzjheXIl2FT4PL+rnY
         HbEw==
X-Forwarded-Encrypted: i=1; AL+hErEZdov2bjnwAQIqDmMPwg5e/qBI3sCr6e1infikCdFZGd+1Oy3qA6zNjh09SvRhu6z4muiuz8Uw07/o0rnr@vger.kernel.org
X-Gm-Message-State: AB4q+uGjrgEQdAZp3L2xypADf4JgglCVq8RfJKgyKhg74GvN6S4l4GQq
	cR93lIWecf0M5OqVWifyz5S6inGdN4K4FhLknJwBNKKKvw2syW8rOLDxCN7DxLnUUzgI007cgjs
	QFo/GWgPVGTA/6uGyk+hJhAFGy8vDQ7cQqFS6EjPjfzruPAnYZXCdgsCIKFS/izAAwrS7
X-Gm-Gg: AZFdTZf3b+Sztfg4NGQo0cwVyXSOJxNqJ/xk4R53S0kghoz2NWpvWGFIUyy77xx3KZQ
	ngCfMLQ3uVwBnFBg6za/qFeDyv+00lInTz2wrM3G1mXhCwmAAKvwonnh1heajgKvfpttMb5b2l2
	HypzMT7NMOr/HIg0NQNjKrU4jqk+/dOpcNUam3ETQCgruAw6KkW4HireJ8lmEvqvVFbk4F/KGu3
	+JAlVGnGmDwLAlGmonMquUQddp4HBmeS9ISBdwHVKmSJO7gT9LyogFGFATVMBMbEaYbTadzdXNP
	NTAGdFX8LsiK9l6HIVyndnjzcZscVw4qLkXXh9eIx1zryl0t8qH+vAhVyYwvpLgjc6MK34ZxiGu
	+9Yzcc1G8WsuyKwuMa6Y4vvgaazxQCA/3EIFJ3c+IACyPgdG3w+cDmTtDx3QEllucn4xunqGEWV
	WqFp0tjf+0qPuQaRNZYNrAVhQ2WUVqmMPYnDp+PgngFeWi05ll3GlwDy1bmfpZCGNjTtNLVLLL
X-Received: by 2002:a05:620a:414d:b0:94c:993a:82dd with SMTP id af79cd13be357-94d7fa70151mr671636385a.16.1797462941643;
        Wed, 16 Dec 2026 15:15:41 -0800 (PST)
X-Received: by 2002:a05:620a:414d:b0:94c:993a:82dd with SMTP id af79cd13be357-94d7fa70151mr671629085a.16.1797462941070;
        Wed, 16 Dec 2026 15:15:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:48 +0200
Subject: [PATCH 17/27] media: iris: don't signal end of stream on a
 resolution change LAST buffer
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
Message-Id: <20261217-iris-gen1-fixes-v1-17-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2239;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=yS7QeKeiH3H2NKvkUx/EDj9sGx/9DhahwyIQChyKWCs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtuOdHbUq3NiX9RE9WoyuWaN2mrv+VWwzY0Q
 TlUzfEqnZeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbgAKCRCLPIo+Aiko
 1XP6B/4rpexUCvqGAcUL1FX1hMSZ2SJi9ZAK2cwbM5A0Y1JKg89RE8HXoefN2kZmNLkVpiKRcdE
 W0BUTWJmuJwIPwXSdHBp9FfY3uBKw0PONeWMckcHsbCc/kxxSZ4s2jttUcLbeBVb9YQI30ey/vb
 9VyPupRIXe/B6s2TrYGr8Ta9qqpgiYJuLlbJV8sYd3zFhYVnD9brHLQKnsOCoREsn/F48WKJ4EZ
 pWh97/bw31+WOqas8thmrdrvWnwFJ8L+4G583L+1ggf5hPOXzNDptJtBYIM7cWs/Ik04/p1L5pZ
 O1lKXOP51l4e0lPz2mB3EwyhN2LaGbdFvYVK5pn+tP9WzlGH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231b9e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HCfOW19tE_2dJwMoGqoA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1AP56cCEOY9Y
 TbYu1dyxtILpQ3P/8mfb+2Jq/X6MCmWoAtpneVQen3+ZCeqz5t/e63xYXoFGDkyIPIpxtH9CgxA
 E/FBvV7xJehWqHZf5re+P+4F9dp5Hpg=
X-Proofpoint-ORIG-GUID: d_dYY6JcE-G6SxIcaWrNmV6cQKKHbyva
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxcEuUyOZpaWL
 J0ZJY6Z/leXTLxNh7MPwhI+XpKfieRtj0XpFeEp+O4XkHc+J5semg414MeszRBTzHQGo76XQS7P
 4Oz3DnRVN2300WS31Dz3QoI9F/UZfo84o0PfUVW0xmimn9ry+284BkJ0Nkt9+Z2H745Vu38VWV9
 qTzR3eyv8cab+DekasHQHj1PW5vSwUECZdyqCzRBonv96mgxg9Pr7DcbnSoupT1Ohp0ArM+g7pT
 xQ2vCOib9Vt9dO49whFeIAUjUKsc+aGxUzapdtmXsWLEWdU0EGkeY7Qo0RQaqLZEXHHN3z3o6lA
 4T+Bt3UisEV4qBG+CZOZPHzZtleZwRO7d5rwcuCgGAO2865lojUy90+Ye/Tzl2guCNFycIRddf8
 iqdhBIpKROiX3KXb9Mcp9LYFKL+VoGqB1Ih1UVFjs2bTvT2YULTW53g094oLe7wm2Vr96eceJKp
 hIihU+GSeAz6P0dKwdQ==
X-Proofpoint-GUID: d_dYY6JcE-G6SxIcaWrNmV6cQKKHbyva
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092

FFmpeg stops decoding a VP9 stream at its first mid-stream resolution
change. The capture buffer that ends the old sequence carries
V4L2_BUF_FLAG_LAST, and both the firmware response path and buf_queue()
treat every LAST buffer as the end of a drain: they queue V4L2_EVENT_EOS
and mark the m2m context stopped. FFmpeg takes the EOS event as the end
of the stream.

The LAST buffer of a resolution change only ends the current sequence.
Send EOS and mark the context stopped only when the LAST buffer does not
belong to a resolution change.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 3 ++-
 drivers/media/platform/qcom/iris/iris_vb2.c    | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 310a0cb89608..949b7fb7fc69 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -930,7 +930,8 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 	}
 
 	if (vbuf->flags & V4L2_BUF_FLAG_LAST) {
-		if (!v4l2_m2m_has_stopped(m2m_ctx)) {
+		if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+		    !v4l2_m2m_has_stopped(m2m_ctx)) {
 			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
 
 			v4l2_event_queue_fh(&inst->fh, &ev);
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index c5b5cfee938c..1ad0826da1ec 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -343,7 +343,8 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 			vbuf->field = V4L2_FIELD_NONE;
 			vb2_set_plane_payload(vb2, 0, 0);
 			v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
-			if (!v4l2_m2m_has_stopped(m2m_ctx)) {
+			if (!(inst->sub_state & IRIS_INST_SUB_DRC_LAST) &&
+			    !v4l2_m2m_has_stopped(m2m_ctx)) {
 				v4l2_event_queue_fh(&inst->fh, &eos);
 				v4l2_m2m_mark_stopped(m2m_ctx);
 			}

-- 
2.47.3

