Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588678;
	b=ErirKoUJ2gcpEBz/jL5avkudUsTLDaeGQFJF+cj+RSlNaWKG9/x1p21IZjMLdxRoHcHb
	 F4Dm7IOX1I5Ln4elQA9B6vZ7MxMC3xmHj4VoLMnZQW/LOkDzXDPBI7UQ5hYeFJ5rL1bNE
	 O4PweeWhNevtErKzg78TiH55GnVrp8SZjqZCxjey+qwKJXPXpd+jYW9g0sWNmnbwH6jQY
	 IsGjO/bC3+dwap88Qh70U3yv/UcTXSClqKAYIp4po6hHvmpxXBQfvM3qidd/mmylj5hXH
	 EJg4MmRBZ2yLnL2Vnbm0J42Cm3JoMqYkT5NOsrQnoSaCgjbzCACAloVnHxkRHUwf0cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=;
	b=Ojuozq1A8bcBnWBx79oAEPlrVpUdLCa50LQS2hX2uUCzp+28yLR0kvn4B5Q98BCiY5WE
	 VEV5M6UwIgxxhacAR8QOCcFGVMlRTZ27ooD2T1McL/6+PKRCNluyK+Be2i1MnRav01MxI
	 RwpUrZL0Kb4cv8Xc7rFjG/OmlFJ6934l09Tr8V6Wu5sMJ8jGmv0ByuUqVwjpgQc95xPv9
	 lVLQ3ESUcPaBKjwoeoktpRDYmM+Tx6NHgXiV0Z8kvf3IkxpvwuJe+hNk0EPg9FR+xGe7N
	 mOlhWrtSl2G0byOkBH0xyXEKrobyf9PTG7LFU3ISOqqyx1pYJYg7edFG8BKEuL+U0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Jb/3Vm5q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXi0Xkw2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2935E606A6AF
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2935E606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jb/3Vm5q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LXi0Xkw2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q1vv1844679
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=; b=Jb/3Vm5q92j7CXAz
	MGjofpZwWDHMB1JbnSAAz3v5gvEEFY/j1lIyqPZgluslcocr0ESdL6DgszUPr7qN
	p+cYcLisXn1xueOVOzk09UEs79qDQSkhZK4DqYKLkhoYUch7wvu9VSLDt9732HCa
	dfhUaYBiJFFiApQthcbSX0avLsEEQ02zjGnBn68U9x/GqbaF+slc2ZXPmTSWREsT
	7D5c9uvY2nEiVDdHT53F8QBasOUT1+1AryznlA2Fvd3VHXOwnOdWGj/8r86KE1Tp
	qYfm8tjs0g4TnWC6fB6hhWJp18sq4weWSwQZ5Mj54UfW0bwaCbS1CxtOPrNyCcHq
	2fPUeg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0xm5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso281654685a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588673; x=1798193473; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=;
        b=LXi0Xkw249k31obFh8bl8+XHM3UpKPezSpUWGt2CIMiiU+f6NXH2CdSmS9drJJfERG
         qqegyT4VWACYFFQRNr01dYPYIGzjgj/A64cI4CSvQwiwVkhqO0QR3MZI8tb8NRLUHMB7
         yZfKx2ybarEd2+FrPfybHq/UKKz+uvliDho7N1AIdhfvJz1ujnKYvqMSG3VvAqfiPblM
         WRKKfPCvLotkHEFlEU9QKeRP5IwpWcTiYONDZAfjxYZMDx3IjYdBJLDeSDRINKGVQbwF
         dCfmtkYYMafvog5C9geQdOvoLEMc7Qxn+yYkAfz3MNep9friZSeinHvd4SnnNqsC4fDr
         5fPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588673; x=1798193473;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=;
        b=FPkbDItaRZW9P8D9EX040PuRJRXYRX2x/0UFwbJkBy1/grX+8xGAAG5SsbZoGnjmEa
         ftkiMv/big52TP92ZpwHLICP+Fl/hbcF7QMy1j6P4xOs3j3+OojcESrZBeVyhguUG80F
         XNz7QxnHGASv1+t2/r1kQjSh0GY8RpYNk0xO8jyrcu0rD8biyBErw8eEgBRPL5KLLAZr
         Zuf6/L9d8BbS2UXMVgZg3CMeRILIdp5RPLW9tZxbSQ2ws0hAZ14ISDean/yT5AP0mZGw
         NHCPkCRKfFQZLn+PSfICI7b11gNfDk7rS9F6XJZn4Hlv8v9lLYo6E3Rg8E4UIuTVlN5W
         bGag==
X-Forwarded-Encrypted: i=1; AL+hErErVlnKru95Zk9DJtZ/2/r4DABLtAd1C8mVNZ6MGMMTbgDThWbB6PJBy9aJNPy+33ACd3R3yVPpLXI4LJhi@vger.kernel.org
X-Gm-Message-State: AB4q+uGKWp2J1LhwLAswSaHyLDxCHdt4TUGY98oPnVt+V24nMIuNFhGM
	gjmDDxfWoCHCc7mCGGpCVcHrscT/YT2Y28nWHE9+9h16hbyzMvKF+NY9dixD4RWBtkFWAcXCCHB
	CHVCOe11iZqfR6iinkczqZ9TqIpVuuvjE4ETdsLAsJumEoe3s5RK+Y9pNQXUmrVsDzN3x
X-Gm-Gg: AZFdTZcFbdZrgPKRAw6ZR3hGXTCc5DqzZ+EcsrBX5L21/9rcETJBZtudnuGEOGR/ESu
	cv5RfxnuivmXvCX/7V9Z+sA5LO043rLduTS6N1jVugmcBtqDUs2F06Hm69lYYN8WB+4fR9Kpem+
	gLPiR9Xi2Au02p9JY2piH7JgC05olE3tQ4+l8qQfLxBI2bJ2q9lYeFYKIsAqrgZ/c301olKoj4B
	i6RuW8NDwFzfK0V7MVoBNNt+DXGhBbGH/yuMfA01kR2t4153f4lU+QIq1Ag9e7BtTT0sbwm6OgN
	mTaUGDkPI/FpTpsCcpLFz34k5S6nEhjLCju/bnqbHNe00tR39LF3/YpkkMYdjRytG5d/FEjlfdY
	I0XoGfKYbvTe2ByRAT3TSM9m0X0Rnoe0+q4HJIeeZBS0QgGf5YNGL+5PakW3xdprGS2Vz50ppTG
	C3aTdEIoLMK9/ci649LVDfAzPcPNel6Ic+ncilBeYyHsQDfxrnaiNF8ZSyPlVuNU+nnSCfD9ghG
	5GSn+GTiUnCSJ3v+GH3J8+hMs6YfBnwMN+lte8=
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr642790385a.71.1797588672446;
        Fri, 18 Dec 2026 02:11:12 -0800 (PST)
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr642788085a.71.1797588671925;
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:07 +0100
Subject: [PATCH v10 4/9] i2c: qcom-cci: Factor out write command queue
 programming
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
Message-Id: <20261218-cci-imp-v10-4-a84394fc76ee@oss.qualcomm.com>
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
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: MPDuVQO1-7pPAZsTMR_i21JW0_ZCIGcw
X-Proofpoint-ORIG-GUID: MPDuVQO1-7pPAZsTMR_i21JW0_ZCIGcw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX5o4NpbLyn8DT
 a4i0kDebhAo/t5XkshevF5vhNnG12kJ/gsWNZoxW5saQHifREQM5vh08mj/QiSDTfY1rVsJats1
 kIVMXpS7uM+jzZK+baoRSiK6xRikd8f6WCNPhPN3JrRnrHLCHobHqKyaHnbh7Btz+MOHcctzepx
 veUv7mqN0GEBknvRaPBSqYZDKjhdeb2pGP6o3yvnXYvp/kHhegSnb6HqMbpCZdS8Ri/A+PmPR++
 PTSwmzLJYgCXFF5neF76cXKdJxuhb0Jt7wpG10wlsDyhaFqi9OwXEN9wW1ZJ9TPt0tcUqo8maoC
 dieUzlRHL3wTfQVtZvWY2xokz2Rp7CCefQnZzcCtwuefbLvQE91+RXqlBxF+iFlN7coEHmZyup2
 NGrVr9I/pUBbRt/E9ZPxdrwvtiqyk9gQkRFPwZCWtDsav9jUmwG4+CBGPhpIKAAHFnG5zcAHlTr
 XDXkw6QoWS7IJnrjqiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXx1JpOFEYC2jr
 SmvzB2IvW4WdW5ewDzyFao8C9dFvptzQ+RydnsPPu9GPSNS1kxzN2NBbGH3cG/ey94M4Yv7iLHO
 vVq/4/HM1bIJESHSg40qbYINS+IkdXE=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2506c1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

Factor out write-command queueing into a dedicated helper and replace
the manual byte-to-word packing code with iowrite32_rep().

The resulting code is easier to follow and will be reused by
upcoming burst-write support.

The command is built in a byte buffer rather than in an array of
host-endian words: iowrite32_rep() streams the buffer to the queue
without byte swapping, so the command header has to sit in its first
byte.

A command can only carry as many data bytes as fit in its words, so
validate the length before building one, and do so where an error can
still be returned. The I2C core already rejects a transfer longer than
the limit advertised through the adapter quirks, so this is only a
guard against building a command that would corrupt the queue.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 44 ++++++++++++++++++++++-----------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index ab7eaedf38a8326ae38776f5cfb22a7bccc4bfe3..3e6f191f8eaca1c205cd9e9e4ff60cad3e379a66 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -78,6 +78,9 @@
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+
 #define CCI_I2C_REPORT_IRQ_EN	BIT(8)
 
 enum {
@@ -480,42 +483,45 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
+static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+{
+	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
+
+	cmd[0] = CCI_I2C_WRITE | len << 4;
+	memcpy(cmd + 1, buf, len);
+	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
+}
+
 static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
-	u8 queue = QUEUE_0;
-	u8 load[12] = { 0 };
-	int i = 0, j, ret;
+	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	int ret;
 	u32 val;
 
+	dev_dbg(cci->dev, "master %d write: len=%u\n", master, len);
+
+	/* This condition should be guaranteed by the caller (i2c core) */
+	if (WARN_ON(len > cci->data->quirks.max_write_len))
+		return -EINVAL;
+
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
 	 * This is to avoid overflow / underflow of queue.
 	 */
-	ret = cci_validate_queue(cci, master, queue);
+	ret = cci_validate_queue(cci, master, QUEUE_0);
 	if (ret < 0)
 		return ret;
 
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-
-	load[i++] = CCI_I2C_WRITE | len << 4;
+	writel(val, loadq);
 
-	for (j = 0; j < len; j++)
-		load[i++] = buf[j];
-
-	for (j = 0; j < i; j += 4) {
-		val = load[j];
-		val |= load[j + 1] << 8;
-		val |= load[j + 2] << 16;
-		val |= load[j + 3] << 24;
-		writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-	}
+	cci_i2c_load_write(buf, len, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
+	writel(val, loadq);
 
-	return cci_run_queue(cci, master, queue);
+	return cci_run_queue(cci, master, QUEUE_0);
 }
 
 static int cci_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[], int num)

-- 
2.34.1

