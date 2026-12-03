Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316837;
	b=igTf94YDJGsLf/tTYWpl00H80cJB+1gVuOig4MuauJXRsL1+wrA8wgjP1YUzDX7/vG8e
	 ukXgicZsTe8HpOiHixnypmaTv4QmdMa2yrRqWA8awNBURYczr3Rebv0oBo9fsLIknCrZL
	 MXxhx5M3XtVS+jKDDc47EBt2cx/LVybeORiJsAiZqn/X2SS/ID9kRKRLOIVXuiqLIY9KI
	 orqGxn8H02mvAqEEAXiAnn2PDmK0+LWat+aYnrX7o31w0iAoMwDDNHVB056dXCmMS0II7
	 4dzCwDcY0VI6rr2/65Om9ARk1LZj6RAYK7pZbDn7TwMQWGc+LLzOScxMfsuENDwacyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S+fr3MccOEFDOmkFyeJUUfNb8FA0FvrlZ1WDZyz4guU=;
	b=eN+im6xDZK4uYlcCtJVVo+0EXybe8h/JPFKrwsYgVDxnkM8F/UuawU0hNQvOaFEsaxsX
	 VD28717wrY/jrnrbdvUfwKMcDKhCDIXHiVfjITE62MicIE2dw/Mro4e62m+R0NEjE1mzc
	 HCY/C+EF/RZdkxr8dcvZp8n8cwGHXNRnjh/NmwSPMu/IM/lrg8a3iPi69jQFmfC2W38qJ
	 cZ9GSFUQVVQgNAyp5ezjduMsK6VLmyHlU1jRmoxThpBUcNKpNw4sDf1r4AQmn/FaQr4RR
	 JSe4nByH7AO6k//OO5rd3OZjG+Ft0ksUUnbgdZo4PdupVXe33Xs+avfunn1BeQ3gv4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lpLv/Wbs";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCvFrK6V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB2F60A260E
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB2F60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lpLv/Wbs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCvFrK6V
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmOw0264382
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+fr3MccOEFDOmkFyeJUUfNb8FA0FvrlZ1WDZyz4guU=; b=lpLv/WbsBEyMCNs/
	kadIk9ayNtUwUtiJf5+MkHb0GVrxG33hL6WTLXjhpn3aAO8yP+A9jYOWKTcxBX4P
	BmO6WSA6HCua/3yTCCRh6lLEeIY+RxzB8ruVDqUjfsZ5PH2Moms6BXq/8IikJd7r
	tNxarKHWWs5w9gHfFCq4goUlkX2QePCkeuNwDQGvfCKkgL70b+0iqhVw2+PWqTHC
	jml6chOtoZyPAmCFPXviMyBDdFl3hOR0ZR20nkh5Bi36ah13nf159VmQgIU5m2UV
	9Ta9oBXIJ9TNOxuiho01pkjEdLwnt4WzB09THE8Xqww5WKjrfmzPoxXX1zIBgfRm
	f8JPWw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5sx6f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:56 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dd762487so1082356d6.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316835; x=1796921635; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+fr3MccOEFDOmkFyeJUUfNb8FA0FvrlZ1WDZyz4guU=;
        b=PCvFrK6VkD9l76mos9AqbIeU+OQRwwPEFGKEoGptq0HbMelVyTdrs9X6EUFFbw70By
         ckueAdz4PHKsy/dBFEnSCxPp5sPkfPgTEuoTUAPP1jXy+WiAWkVFTJIXgaq+CCl8Oss0
         iUBHIEKCjQWryVNVhU5k7bfQ3agMov9iJNI2emziQmEizjjlD7kxgv9BA7ILtFjsjkTG
         2a8YvRJMjciZKHFXbxIyQGUifOsvO3E7A7gJhAI5TXnZW9SavkHiVrJja4+3xuJy4GZd
         z/TXm3O27hqHkKlSMaVo4seIg22yEoh+C1PacNWg+R/T64AT9gPQUO6G1ak1WiRdJGVk
         M9nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316835; x=1796921635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+fr3MccOEFDOmkFyeJUUfNb8FA0FvrlZ1WDZyz4guU=;
        b=r3gjDyq1QxQI+H9QOzzA/syU1TUAlEgEqS5qOb7uFaMw6fDHoS8HiXv11JazKna0gO
         DkMKoQD13gp5y1pvA9KFFcxaaANZ0uFrNG1PN217Wm4qnqf//FQVWFc0mKtjOcGJKyP9
         82HF9cUhA3dqYjzYfyyiM6I0iZ2TQ5UTfXhIQw+HkcsRrqkWH1y6Jal0KGpm332uicMl
         1fwg9Daa64XfRCZ8BDVJdFZ5GbS15mvmMOlTPZM+w9dsflHQq4oSBMAZdSxuUiAKHifk
         nxMlhQwTGpFcOg5WzCy8+LV//1BlwzuQ6QTQMPG5rvmIQdfNXOG9c9rExMz9dYd7AHwD
         x91g==
X-Forwarded-Encrypted: i=1; AL+hErHANzrYEQ68R63PNSqDADr7arlE8/JgQsXieuf98tikTl7ReF16jq/1AXSw0afH8YhmDMW3iF6bfeVTP/1T@vger.kernel.org
X-Gm-Message-State: APuU4Z9/tnvVv+t0Vq6DHHEbjVbAibWjjkXfKTJ2oe2ZM5upOSUPpZ7d
	vPZz0qBhyrgmjFAIaRcJkkBIj34fdxHawf5GtJGdEfJxabFXuC70l7Go1660g6asdlFdeXrUHxY
	DLG/Q21sLOOaS++QIRbGbZ6kt+Tl9Gd9SHWtR8q/FeWVq7KaNm9evl0WQ96nh4quCmwOj
X-Gm-Gg: AZFdTZdfPs25OBUZAA2FaftqxjmA23wkSlJHmn2ykD4Uugf4QSnE2I+HmgHmloTAR+J
	KvNM2GseVgo2UKT9HJTgs4CnUtpm5TqetfeQqH/sm275RTb/fYGrtjoHfaP/jvTkqqmjT1gmQUl
	VjyYB/5mWE6ZAzNKEdLtaw3VIV8MzyZA+GSfHsciTsYua4ClerBcPWmT6b+tOFCPRQvaEI1bGuw
	kt6MEbFjAbhRHhza/ZSy73T8OBCGo7N8k6dbrK55VWUHO2xUCJ7hXGGLuxnMqVn1xN1QaaffVZe
	cnvh+8rSbmnkLQJB/V3RVfGHSr8xzkzE0PJaxd+bnG0wUsfutYgcwt8FCpKM7OlOXfQWF47o2xh
	ywKu1FbqECZolgj0qxT2ymAN+DhnS7YrWu6i8dACglLuoD4ooSN9MMxHchlpB6tKB0zWmyE4Y/i
	v38gaH/SU/ErbrbmPD3IdcWC+gzk6wMy581tz/vf80wM3qfViGSS9Rqbdj482ya5XreMqZ2g7iE
	5EfS+brdVJ///xKGO/Rv6mvI+gF
X-Received: by 2002:a05:620a:1313:b0:93f:23ef:d6ad with SMTP id af79cd13be357-949ba6c7823mr8076362085a.0.1796316835349;
        Thu, 03 Dec 2026 08:53:55 -0800 (PST)
X-Received: by 2002:a05:620a:1313:b0:93f:23ef:d6ad with SMTP id af79cd13be357-949ba6c7823mr8076357285a.0.1796316834716;
        Thu, 03 Dec 2026 08:53:54 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:54 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:46 +0100
Subject: [PATCH v4 11/14] media: qcom: camss: Stamp the buffer the write
 master is filling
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
Message-Id: <20261203-camss-hw-ts-v4-11-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: pcVKn0BVkWTzNinyDrO_lUH6L64ncBaT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX5V2dHPkUJqzb
 mxCbfF39xsVrPQrF2IvbQDG2iyXtGNIQn+UEeFQWcSzFdg9avTm/UXEPkGEmAxlZtNajUmhHIps
 bYejHVNH7ImHOqS86vVUQ5pAHYEnbM4YdvH8ijTm3id+KTXQzVrdG7lrRDMyjZi4bLcN/TrGvPi
 lOEsEYsTASFC4Y4dvvYUk83aZJxRtKu0KbMTZbOgYWI+kIanHni9Oj0fOvZaiEOeO055r76mmDY
 r4LeA2cizehTktsV+P1vqQ6nqnxTZakXRGGIy8uVdEbdSB81ei9NmZ2ohMnu0dRbtNZZPDRfyEW
 KNRSc9UplRGPGRMsOTP85hDjjZaFT3qoZKRNhn752Elh6Psjm7YRB0H8nKUfABBZbAO+vqwmAHb
 yntPH0w6QoGPv/Dn8CQgy7lZ9vgI5knRGuxR7eBqS3vvd4VzDsuEpd7LLiH9ZB8VcpetekvASY0
 Z9nTiTJHwDVdHvPsKbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX24L2I2HmcjOm
 mKOgjZE8+6JTPonhflgtNzXFQJIyliY2CCN6K8RX/9jBdQmKw1u5QbpbWCiDeGEt1+GB+SioQvI
 tX3F6OVnF0pAbQdwbrtGMqCwS9pAkbk=
X-Proofpoint-ORIG-GUID: pcVKn0BVkWTzNinyDrO_lUH6L64ncBaT
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b119ea4 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=fSfWydCY38xOE7IzwkwA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

The SOF timestamp is read at buf done and applied to the buffer that
just completed, which assumes the frame that last started is the frame
being handed back. With two buffers in flight that is one frame out: the
buffer completing was started by the previous SOF, not the one whose
timestamp is still on record.

Describe the buffer from the frame start instead. Ask the write master
which address it is filling, match it against the buffers the output
holds and stamp that one, leaving vfe_buf_done() to describe only
buffers nobody got to, which keeps hardware without an address report
working as before. A zero timestamp is the sentinel for that, which vb2
guarantees by clearing it on every queue.

Buffers are filled in order, so a frame starting into the second slot
while the first has never been described means that first frame start
never reached us. Say so rather than describing the wrong buffer.

Suggested-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe.c | 70 ++++++++++++++++++++++++---
 drivers/media/platform/qcom/camss/camss-vfe.h |  2 +
 2 files changed, 66 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 87fc09f7849c6e147d2a3a8fc85233c2e1f52ebb..0d06728e54456ea56923611cf9c19f3a0cacec98 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -473,12 +473,15 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 		goto out_unlock;
 	}
 
-	if (line->sof) {
-		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
-		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	} else {
-		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
-		ready_buf->vb.sequence = output->sequence++;
+	/* Tag TS/seq info now if not already done */
+	if (!ready_buf->vb.vb2_buf.timestamp) {
+		if (line->sof) {
+			ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
+			ready_buf->vb.sequence = atomic_read(&line->sof->seq);
+		} else {
+			ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
+			ready_buf->vb.sequence = output->sequence++;
+		}
 	}
 
 	index = 0;
@@ -509,6 +512,55 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	spin_unlock_irqrestore(&vfe->output_lock, flags);
 }
 
+/* Retrieve the buffer starting at a given address. */
+static struct camss_buffer *vfe_wm_curr_buf(struct vfe_device *vfe,
+					    struct vfe_output *output, u32 addr)
+{
+	lockdep_assert_held(&vfe->output_lock);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(output->buf); i++)
+		if (output->buf[i] && output->buf[i]->addr[0] == addr)
+			return output->buf[i];
+
+	return NULL;
+}
+
+/* On SOF, associate the current buffer with the seq number and timestamp. */
+static void vfe_sof_notify(void *priv)
+{
+	struct vfe_line *line = priv;
+	struct vfe_output *output = &line->output;
+	struct vfe_device *vfe = to_vfe(line);
+	struct camss_buffer *buf;
+	u32 addr;
+
+	guard(spinlock_irqsave)(&vfe->output_lock);
+
+	if (output->state != VFE_OUTPUT_ON)
+		return;
+
+	addr = vfe->res->hw_ops->vfe_wm_curr_addr(vfe, output->wm_idx[0]);
+	if (!addr)
+		return;
+
+	buf = vfe_wm_curr_buf(vfe, output, addr);
+	if (!buf) {
+		dev_warn_ratelimited(vfe->camss->dev,
+				     "VFE:%d line:%d SOF while no buffer ready at 0x%x\n",
+				     vfe->id, line->id, addr);
+		return;
+	}
+
+	/* Buffers are filled in order */
+	if (buf == output->buf[1] && output->buf[0] &&
+	    !output->buf[0]->vb.vb2_buf.timestamp)
+		dev_warn_ratelimited(vfe->camss->dev, "VFE:%d line:%d missed SOF\n",
+				     vfe->id, line->id);
+
+	buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
+	buf->vb.sequence = atomic_read(&line->sof->seq);
+}
+
 int vfe_enable_output_v2(struct vfe_line *line)
 {
 	struct vfe_device *vfe = to_vfe(line);
@@ -569,6 +621,9 @@ int vfe_enable_output_v2(struct vfe_line *line)
 			ops->reg_update(vfe, line->id);
 	}
 
+	if (line->sof && ops->vfe_wm_curr_addr)
+		csid_set_sof_notify(line->sof, vfe_sof_notify, line);
+
 	spin_unlock_irqrestore(&vfe->output_lock, flags);
 
 	return 0;
@@ -849,6 +904,9 @@ int vfe_disable(struct vfe_line *line)
 	struct vfe_device *vfe = to_vfe(line);
 	int ret = 0;
 
+	if (line->sof)
+		csid_set_sof_notify(line->sof, NULL, NULL);
+
 	vfe_disable_output(line);
 
 	vfe_put_output(line);
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index b0921e348f2c73a5533c196400c70da187be2cee..ca2d47219545ea91b1bbf1a616bb0b4b36b507d6 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -122,6 +122,8 @@ struct vfe_hw_ops {
 			     struct vfe_line *line);
 	void (*vfe_wm_stop)(struct vfe_device *vfe, u8 wm);
 	void (*vfe_buf_done)(struct vfe_device *vfe, int port_id);
+	/* Address of the frame the write master is filling, 0 if unsupported */
+	u32 (*vfe_wm_curr_addr)(struct vfe_device *vfe, u8 wm);
 	void (*vfe_wm_update)(struct vfe_device *vfe, u8 wm, u32 addr,
 			      struct vfe_line *line);
 };

-- 
2.34.1

