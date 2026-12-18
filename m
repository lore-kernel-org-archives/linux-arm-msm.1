Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588677;
	b=zJnA0v4Hs4HuiszplJjhz3y7Br/QTYxLO09flU+MJnH1A257m3iWC3RGtRGPMMWOHxTI
	 n6YFjhTVcaYEbD6QlsC9qfOQzTqnRqqsdyswl0Q8eco452O9e/kwv8REAw4AHjz0eSWr0
	 vxsqwey7ro6FX6wPDvJCCdVlZXemNPAr35a3/SRb+kuZY92LaCkyl+o81FoRTN1wlBEcO
	 ZyQyLKW8U92DaEcl/5390ImlF2NegGlIxcqsRgfaTkB9Y1GoVkPCuKXZGYLPcr6aAslyQ
	 4uv532ee7iE+zr8fisPX0gmNRaYEPF/6N2Q2oB5CAFpbqgkG/iyVFoEapiV4LKqciVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8xJqu4UphgaMUg08hzSsXUzArboZeSP3Xf/BmLV2Lzk=;
	b=U8vHlBJU4CkVYv1rS0NSWOtWxvuzjD+6puxfaLkWI0YiF+XLhoFj10l1vQvEVm83WHFd
	 atcW60JsDhEpsFLSUotTErDeLPDzH5B2XuGljCuPsa8x6VhC/8BSgEfwngaZUM8YP1IN5
	 O5oUrcrqpV+3//GdACFaBXF9xrHOfhpaOphVR/4KEtweP1VLHtTBdulJNI9Fs0s6vKPuC
	 MYGu0WhRNKeqySMtLfiy4+mopSYE0myxdJCUJ7CDYi+YCGJbZ0vjDf2VQOhQplonGgTt5
	 XLGYiQ2XBeHEwcBOxDTvqofM/5rleoJcj0GTuKp77AYHeSpGP4jyNHsw3i4Mpy38iTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okOMtJ1+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDN7U0ca;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C41606A69A
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C41606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okOMtJ1+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDN7U0ca
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pv321844570
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8xJqu4UphgaMUg08hzSsXUzArboZeSP3Xf/BmLV2Lzk=; b=okOMtJ1+a/yXLxzA
	4vemu9v/Mw93Zo4q/+g3pdwhwvsTCZ/iVCsmAVl0e9CLweY99reZJFhl8l9BlaoC
	5NnnpjBYx1O+atIqVSQZvOmXOvBdXzBKz7jNHD/98dMtQpxYN7/5HoY5y1wZZIsg
	lRDNFB1cJtvo7u6LoAz1Z1JU6oEdAa7XZnXXcfkJ4UW9N7VHx4MI5vjDgOmHBcsl
	yynOv6GYflZbNWRMKUeFJlfmqUQq+R9PEoFp/1yNmCk/ObPP7uTUX3gWFRZ0Pz2e
	qb6CJ2BC2kqJ7LbsNHRf2oiFD0W88OrMajZd489r7dxJ/V88YBUsBt/Kvb8Bh6Xa
	0Oc4qw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0xme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so482493285a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588674; x=1798193474; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8xJqu4UphgaMUg08hzSsXUzArboZeSP3Xf/BmLV2Lzk=;
        b=FDN7U0caS9mdgupT2haON7YKb0rWkpVtovkZwEYnBWSdtJGu7lbnaXLuxROQjGw3ci
         RRaeZyv2vZg/MRdfRytsekjRWsnUhRu+PfpBMK7AQd7Kb1yaZYDvtMuD8sT5NRfXPyH6
         scXVUUNKnV4wqyravN35uhlimSEm0b35LM/OkdHNxW1d9XfVMl7y4mv9xiYufxU9jLtz
         zYTOfZ6ha3JQrR4k5P0Sg5pexwXmsF8/RAER+670VuqYF3zxZ4QdW0YLt8PThjYNLU/4
         VWUhC1XMYHx4yW986dSDICjd2KG2FgzOC+HrrtOX1A88iNpx7PVdDddk0kAcsBHFcFgl
         9CPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588674; x=1798193474;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8xJqu4UphgaMUg08hzSsXUzArboZeSP3Xf/BmLV2Lzk=;
        b=FB2BWiFobqHy9q5t+69kN1G0e23k74DLhJArBJreVjKTs+SZ+I3CKOfjIw6MapCXtH
         gPoJ2SIYkIIMR1g/ceY7d766/Cc4aaoO9CPJNdBoltaLXAI3rdFC99c4v4fkgNTRv91Z
         c17j15YOx3frelMMXzG6XAAYZh6jSqxUgR7z2leJT4bDtLGOFr4/6K67pmy94Drzi4s4
         zkUIVcNM1UK+KrlANSgXoW55ybP6vY7o6Ca29zaSP8OCqbktdX9TrkDrFlYlte8ErGjo
         +5yR9Q1ctMoBXraom3BBRxpUSi2AAipn3FnI5iRYKDLwmgJIVAE6WfgmzFTfTih3xPAh
         1DLQ==
X-Forwarded-Encrypted: i=1; AL+hErGQrMKFph15c5T1G9nrVdzpaY0WAvP2tlvKqivprxBBAC7fokZWd3WLqAU949RPOrGRth79XtQohAU5VwYQ@vger.kernel.org
X-Gm-Message-State: AB4q+uE7hEUfXXxBrKnpiFGoWnv7WMcDwwDcA+ADJAZGndCoe/oY9VQh
	rGJZZc2bnJjUG65milkkZsPNaeMZ/wOnaEP4HRU5EwNoBV3BR2DCqivKr9melzlpf1AbdexdIGG
	Eqz64t3Wh3ZHmcnyVPO7fhHARYDHHwiXJSh3aJ5UaMpVBXUtbj06clbOo4PrJEiLU7Czb
X-Gm-Gg: AZFdTZcMKF8Dry75YYbRAhBYks2PB6DlEqMR48hiwcgbTizEBXDHjP+VnHb2NrhA3Dg
	8i4d0MBfU7+0WmvevFJ7p1Hh/zsX1G1rt9qYKvX5U29P1yTLbkldnZROGSI3DHT/mi2qfCLu8xQ
	6YjQSq/NOxoAggsnbCrUAOgMyhvr6rd5+gjXu7WWPI+1dYw3XRfdK65gexy0CbVTTIw9xlNNxK6
	yKgI/qePpctkoHsQdt0n4xzm+25kUPZDWUKxOEbLir+uoD2KRocV9K3UUkt64m/ZtTRMlZgErep
	TKQLgw9yJ/EZIzVkl2/cCm3codMjTk/8ZVa9W69YoWrmWSsCBCeC0sj0FYrI6ANKd26UF2+NVwK
	Hukl5SaBMNiMvmeWjB5dBqBDGSWJT9q7e30Wec7dULzDAFiGft7cF69qDBfvIcG82XDif6gdWax
	13oooirIx/L7Xb+HY2o0psBPJl+EqIpmEPa7EQVDpjUo5esNeRRhVBQ/0l7iPKV0nyCRqU2mTvT
	xpFZNjVoZ/IN8qxT6LEmKW7lFlecS8j/4wkOiI=
X-Received: by 2002:a05:620a:2419:10b0:94e:49e3:acda with SMTP id af79cd13be357-94f125cddbfmr657430085a.32.1797588673828;
        Fri, 18 Dec 2026 02:11:13 -0800 (PST)
X-Received: by 2002:a05:620a:2419:10b0:94e:49e3:acda with SMTP id af79cd13be357-94f125cddbfmr657426585a.32.1797588673333;
        Fri, 18 Dec 2026 02:11:13 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:12 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:08 +0100
Subject: [PATCH v10 5/9] i2c: qcom-cci: Handle and report queue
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
Message-Id: <20261218-cci-imp-v10-5-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: qKRcfFWviCj-dgZMzzl9tTOxX93XdcYQ
X-Proofpoint-ORIG-GUID: qKRcfFWviCj-dgZMzzl9tTOxX93XdcYQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX340V854hewqB
 r6Wzx6DvY/ummS/hIsOTnmbVm0ljt3HRp3O5LGPpHS/I56cpVCyCpQz9k+jpSjkMN4WZ230lZxd
 paoWEF23aXPfMFazLifkWasW6DFgol4Er3uuPaVsHzhBORl4M+idt2733ftoDsYHi8zMzqePKcR
 jirn3cUt4c8wM5deCryaVBIRUCXM0GAKQU/Sacdx4McqYtyJdyftdo18GHjvbDfBE8zpOStQyoH
 v5O8WjYyazyOSVLMzr0EK1itvzGDGLRc1qK/Cm1lxIyJQniaAlKpv6Chpr/pa1qiQ9paiAwbxmU
 fpPngqvcN6Sla3JTOwH01pOJrCgZ8+Ns+cbUzJ+GFqdPmW73TxegRV/hwyXVXRf7TSrQ2WLQXdG
 bhKYzRKGsBhAhAnZBzo4CZ92PLFMv8obvuWOqs/cZoZIVDwW08RUg7TJnRkXb9LopvXxEIUCjp7
 WUC+FlcpJPhfXTXsJjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXxDc7QOX0/VbG
 mcXxK0vJ0QbRbwxtD6MOnhzcXcDhupFQkHsBiD8stbU+sKNc/tzLYQBKpKbHWV061EaKCaWLhmX
 rDilLeXROS6jVc3PGlUTEwSqcgMod3U=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2506c2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR. Only NACK_ERR was decoded, the
remaining bits were reported as a generic -EIO and halted the queue,
with no way to tell a FIFO overflow from an underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 3e6f191f8eaca1c205cd9e9e4ff60cad3e379a66..95143175fe56eb6f6ad464ae88af06736ab80912 100644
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

