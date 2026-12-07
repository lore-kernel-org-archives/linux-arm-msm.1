Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657535;
	b=u+kj93livwUSNzJ6IoDUDI3mqNsJE9wj87t476h7/zWjFMv8vj4ZFyDg6xAR8+GHBP7Q
	 7l80G+C5103BWylLnhbuDhTI0GDiUK4FZhYVDDyp7FlD8pT5Pj3NI11WGyd8+OPM5AY6V
	 3YcuJTX6Eq8L5BhYWEmMGZkQsszceWASTr2Xb1YeFVfdDPpKBG9RzGuJmMfwJpc1jRyVU
	 i7cxKuP+QgXVdJVjMzleIoS+j8mQGwhsJ1b+dJUwDqRzxjtbTN5YVj/7zwo0zJdLz0X+2
	 HauqJBEpbM6OluXBcVkCFspiDqxP1GkK3DcGAm8f/X0exnvBc7gkb6GaDH9yde3ERCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=;
	b=FBI399fbW7jC35k4F+4FsVusKsCmdxk6ZFX6il/wnXggMxawdgv3zhLl7nLglLnY6Rxo
	 /0Y/lhI8neRUNsaXuDuN+qDI/U8jckyJUUUZJp3U5rn0wmqmeDJhyPyXnIF2fZnurvmz8
	 jHAlTlj3/WJ6lFDlVaBo/csTXZMmIY6gBrN618zZ0dpOn5Wyg8ARRIigz+zeUuOC796yA
	 ijiXkM9XTw+5EowidFUOePgmmZU83ypB1dhET16oazFDoi1YdorJJP1YWO/Uj2oDRzdKk
	 KWC8+4nQpYG1G+Ib0J/RQcSS1ukiKIu+7qqJgqGjY7QQCwsswl+OKyxo9TgzSnbQnEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1LbzWud;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EUi4P/Kp";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADC2606A68A
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADC2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1LbzWud;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUi4P/Kp
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FV9Na268727
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 15:32:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=; b=H1LbzWud3RcCVKOT
	Tw+vzyN6qAzGV8oX8ud8RGNitI5/Ney7akku9nP5IFZT0F6e49ydHrvNGwLEuC/b
	dpg6osOxMmYflIc00cp7dHpeo9BDLhh1NDbP01bvLNGM7IrySO0VjSpcDWbyvxAj
	fHTAeQCzDHJREs684g5SaLOGBj1HNQQjSfYP/PZaMaS1G3jwTlfZN8R5zsbx1D/9
	pE9XpKfrJZw8IoS6KGTUo2g3q/s1aGD53joUU6LfFrFMGvBaqRdp+tjDyvg7E8J4
	q6fPwu1Aa5L9R2FXTK6kL1guvuTZOl/4NKW42RHt62lhqoISDXfgRcmBAtQKFRcd
	ss3bLg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew923h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 15:32:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so742127285a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657529; x=1797262329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=;
        b=EUi4P/Kp1xUTIm5mtd3JsjwkZlxQud+ueOO7Qs0Bng5ANWXHmUr+eFivaiK34juZIk
         X2cHiFowr317LhjndhZNxJSApZFDXDI94Zx8aK8owMz5PeV8FfCE2O6+xEiYZlSFPgq6
         eq+cgM/uM/f1VlBp3CZYuxUWtVWJZSAI+Irpk22UW4r5tO3o0micGvHiOkt1TOo8p/lt
         4zdOSIgVizSdBYeT890aYx0mNGXrIG89Gh39zxPJ52s+q9U2htvr0yJ/Ka6XR1Rlufsy
         6mOdUKA3Ktgoe2RhIlfMVFfC3QlbYarl7szU8GOHu7es/r7EdvElVYKkz+XmYtvlwXEp
         1MgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657529; x=1797262329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=;
        b=SXj/TanurQLPK4u9ZlN/cJddyPNGeTgrha6wAXlZ/aJThI36QTN7vI4vuvYnbVk1aB
         DHM2coNciEnwgx/3U9g5F1cI8pwyR2CkdXEhtEyEGFRKcjcIRq/dHsDMJZZQrVTAUUD9
         QxDvxazVq0ZGVUSZDW7QC3o6FZDUJlLt0BWl8GIWRvhT5W2YA3C/eZxbMxsFlukjV+m9
         I9VjjMP80Br+j4d1bTExqaqSQhhsVToda/rLvs+bJS7kvm7Ao2MPjbDlINssL7y84t4B
         Duu/Q/YLSOOumqL4vFfkQvuTwDnUrRhQVZVGMlt5ZsF0h4wIrcfzTla38KSuhm9+ORkv
         6xyg==
X-Forwarded-Encrypted: i=1; AL+hErF9UjtFatwvJQIv6/dm2WddQoguwI+ojUbXRtG8/HA2GS9xAlW0KntymZ7U+9WDcuX1cTyfRA4fMwcr/4mr@vger.kernel.org
X-Gm-Message-State: APuU4Z+WMe+JWd4nxPWUUS+LNR9j8qsr+d45In0v3L8CCNflifWjHpRY
	shVtGxyfacVWZB/A4iDXwtXHmWQOUbnHWuF6KzCqI9rNXpyGWXaRFE73atIuSa9hXtwzfNBMG5a
	uByaY9y42uAyXUdBaRvmczHSt7041Fcdoc8Hl8mKZWL9tMMTVGH0XOfqqpvy219zAeF9JpojfuA
	zFYK8=
X-Gm-Gg: AZFdTZeWmJsu1eRMD6C7p0rBihEctmQ1kUdvLS6E8+jUg1jbwRhT36gFrvOqE2+TM+T
	LR14zjcwTqfMhbRNzyRwegC6tzg8jdse9ak6JEY0CIvVZJc6cf825vvmAuJcAN9S7ZxIRMvoF1q
	XKQj2yC01irgNpDLZ5Ptmxxb5QtJB3mM8lzZJtxqB0YZVLxpVZpUXXsc7YiHAdE3/gqOK/KWgrh
	iHV0rQQtvYuh2RM9fc9ZpDnVl62jqM39iGspHca7mnuBD6ciG0szwtCjBDq4UPYvxWBUu4OSj5E
	95fQHMtq+xQQVU/wFcrnwQyRB1hm44CYvDaMMzNe09lRmuAxehBObGZg9+kZalDYTFNHFeuJDvP
	3EV2jN7mnBwrNwkeV/nSzHWBY6Ni75f9BsJoSnOIXZjNhVkCJkKFGBRFuv0JPs3qphh3rBn4GkJ
	TnalOtO5GKGE3uhBrk0oIg+MCZ41uM7rk2L+82FY79Chz5h6d8QC07yyZgr7untNch1kMuy9cAY
	iY08OrLCOIaY2w8bwv5VoGX2Q1d
X-Received: by 2002:a05:620a:1a19:b0:93e:5060:f929 with SMTP id af79cd13be357-94a8279b6c9mr1668413485a.19.1796657529079;
        Mon, 07 Dec 2026 07:32:09 -0800 (PST)
X-Received: by 2002:a05:620a:1a19:b0:93e:5060:f929 with SMTP id af79cd13be357-94a8279b6c9mr1668406485a.19.1796657528533;
        Mon, 07 Dec 2026 07:32:08 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:07 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:04 +0100
Subject: [PATCH v7 2/7] i2c: qcom-cci: Handle and report queue
 overflow/underflow interrupts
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
Message-Id: <20261207-cci-imp-v7-2-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX3Gfxlc7eirz/
 jpZmGTm3MjaSkmFEzQa18SnHLMK2eDy0o18qjTsSk78eYIHX90SUrmzIYKTWy7S6CfiaddmQ1b7
 rFoLZ5bhlZ6uthFPZNgGcs4fRtiOXO3gaduS685tDKYPmmvFTxP7wZM2JB8n4OyCZMy+HlsV6rV
 GzOVzazVxgBH86vjjp077y7IExDOSi7AAJkI7pq5Xg8oK/n+qHsqQaJQGL/+c6ukxGVHyK/TWxf
 1x0PrqDudZ1hyLgN9Zm0g5VCjrWF+3tBLSx21UWnLcv1FqB9yYw0rrbhmdbRR+3v50rbyy/UFvD
 jDyHJ4bddeJqWws3b+v70UVKDjIV5O2HXmVytIUbrgpSBiZRDLDsLt1RVE6uZDRssXpaMN9+IJd
 6RqzzdZsmQ1BxKh5FWFPopuZcqSEMEEUPQfaZFgrJlYNsrEkJG7Y/UCnvF+hM3U7qpVFhescoVq
 1PLEJ5ng7XA81ng3Dfg==
X-Proofpoint-ORIG-GUID: 9Sbe1bstcYTBIwIhInYCPqKaUNoFjbk2
X-Proofpoint-GUID: 9Sbe1bstcYTBIwIhInYCPqKaUNoFjbk2
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16d17a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX4TWq/DhmDbg6
 nhBBkG9IhfXMYlhNNCACvk0LJBC4O+96BnAUO8fMQ7A/LvbWcz5ygU7MyUoVEva4+CYQkeojMPE
 9jQpzcS+ia9yNpnW6TZrgBBZfOgzvQw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR. Only NACK_ERR was decoded, the
remaining bits were reported as a generic -EIO and halted the queue,
with no way to tell a FIFO overflow from an underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation, and pick the status code in a single
assignment rather than overwriting -EIO with -ENXIO.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 991744ab5ae766f8a311979c2dee07698c3f6451..80171fc128cb84ca00076d33a0317ea3ab12dc76 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -55,10 +55,18 @@
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT	BIT(8)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT	BIT(20)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW	BIT(21)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW	BIT(22)
 #define CCI_IRQ_STATUS_0_RST_DONE_ACK		BIT(24)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0Q1_HALT_ACK	BIT(25)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0Q1_HALT_ACK	BIT(26)
@@ -196,6 +204,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[0].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
@@ -207,6 +224,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[1].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}

-- 
2.34.1

