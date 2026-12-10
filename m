Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897405;
	b=1HEV47uaGaTVMnV1UHEAK2/UQWScgmkPXY7R2/OeGrEcK184DYOd9tniyActZAYp/esR
	 ICMq3p9I7XXYfi/dhfUoAAY4GJPyOKvrnpuKRRcVnI/Yvg0uU1tLvxe9VK1cmNNfPi1q0
	 dcV7ptITODv1qzX4TXvtNeU4uBbcx6iNKlJtGaGzLALYWfGzwwe2QafgyGpfW7VCKtP8n
	 kQiwAL1v7vuBUV/MrUYw8RAr2Y0d3XfGRL+IyYoRfNEQmAwJAl4cWFvy2AEYpZElu6mwr
	 eh+/dADceNXi0sDLPkdnKwyRmI8YqTRwVix7of461DDcbKLm6cr8oVGSVwtXD1nXR8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bvI/AsDLDLU6JS13R7BWTcdsn90uCVKhq2bnZNDq7oM=;
	b=xhlRbyiXBSVDGZwAX8oNdcyWEbZuf0wBllptqJnv7mULJ4lBhKtDqGKfcOP89Fk430wm
	 Vmjq7G13OMgYib27hHA9zBYpkjT8k4TXdkEViO9J707SSFhI1DQl28viREwA5Uk8I5oYR
	 szYVpUKoWmy9ir6tHz9tpmaivuoqZwBCty1ZD2l+nJeoGZ1hfMaAFgoJpa0N4yxbGhJk/
	 i0BzQsxvEVM4yYLldnLn5hL3qEqlmyYvtwXMAKnXeCUmZThwsBUDFz0MTMDyR07Syre/v
	 5PgT7yvjwaKx5I8iftuQUu6C5MB6V7kq5ACd1DpTmmzuOGgRJAN8hRcdq5LghK3Vkxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXLdVlTL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f8UYWPFM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936EF606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXLdVlTL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f8UYWPFM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6SBsi3135541
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bvI/AsDLDLU6JS13R7BWTcdsn90uCVKhq2bnZNDq7oM=; b=iXLdVlTLgphT81Hc
	aZPeLkNaL/O/cuLtB3iua1/In7hkO4V6Xq0fJPCux4fRH2fGnGstz/RxJdt73U0x
	PRV05PhScuo6sUVD7xi8R98tlRc49EH3mLivaC4nUt9ytCugStIzqSP8bk9E7CDu
	qC4ikQvKnxuozwTDPEFHe5hQG8ni4bplHrf4xzK+fKymOW6mOy1UIpJD0ABkJE2V
	XX/uK0Cs+hgIip3o50VDiNsTRedDIbcz8G2nEtnZZ/IOHyjaTnz7I0vr15POph9o
	JE4nNUOj24QlHPeG+18Igz+G1z2AIfwjKJxgYwOynsV3hzj4ZXExrNTAjpZfObya
	tD5XvA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523nbc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:10:03 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso530718a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796897402; x=1797502202; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvI/AsDLDLU6JS13R7BWTcdsn90uCVKhq2bnZNDq7oM=;
        b=f8UYWPFMKmb7PuX9LBPk77+bPlTQr7tLut6ICTL854P680D9jfDzFiDkUoYCoJv+Fd
         RJZz8ybZc64XD7XtB+8XhpbX2oKc+XBlu3Wh8CarxpFQjt4Y8X155MnYNYlwFW/0WPoj
         5gbCJ1bhpd6WWZWDlZsxTtJZDT5jcIKS7jJm6NDNGVkXQEid/kwrlQ9/aVvbYNGM0S86
         aP6Dm9mib11oztQdVVzPkbDYmY5ISSF7TJLlyaRU3GmzzuT6Fni5GYW/C9031b3J3QES
         UHD0Om1QaePr82wNoaaNvSTTXD28j9zjWbVakrRZP8V91sEtnunHj5D2N430xozhaKdq
         Nmow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897402; x=1797502202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bvI/AsDLDLU6JS13R7BWTcdsn90uCVKhq2bnZNDq7oM=;
        b=D3I1jwTelBSU7k5VJ1kZrODwyGBceHmiNWKzw4Ub9XSu1vpWkt6HOpJUi39yt8Eptf
         XWKEOw4FE4tHHiY7gE5wuIL87wtG36dpSXwCBO0SUJkUFi64W0EdN0aYbmJ3YBxyY0gK
         tFdCJXl9EZ3OqxafaZndpXfC8AOs3xv3GZruG7NlcpYkatdAJtZO0QBvx1bXjZ+L+WOt
         1gGb6K3ZCxVdGThKfF6BHlY+rgZ1vIGXF39QjvYYukpMzpGeyo+g7Ja59CEjrx2PMxgT
         aGIArgrvqz3Uue36OfN226brsWUq5EVSxvRDItj7IG0tfYnRy3QTpW4nGjmoXqCKt336
         QYuA==
X-Gm-Message-State: AB4q+uGqe3z0PzxzU1GEqDW4VcVszufjk1VLWtiPm9Lmcvdx18R0WgHC
	968OEsHRN88WcRmOzABerZUXrNm8uvgSENJalAZHbndIQBmK4yPjXcoYpIw2fcj4BYrIjvMUZbj
	aI5VsSFiwSv9ngXJ2MOwNtQM8EWKTAbTnvLC3tLDLywoU0Oo92doZaW61d91dzs5duxHF
X-Gm-Gg: AZFdTZdgn3/b1K4tHM6e9JvBLWs8GPWOEpm2/owNUVsei8YVAK9J1q8fhjvAtIvg2Nb
	coiLkYMDa+1VUxALznk7b3t8d3stnpXaB78llG2z/wnLtCUq4MgKZZecyAnqthpjLBVxfnRo7Y1
	fGDdxbj5ELafJpGvBL3UkniHbm2GHmBnE4TqlXH6/liWpJb+Vr+mJ49JiTp6OFwCq5h5/R/Scl7
	uknb53bRf86ee5jXuVF5Ibkf4yDxdf16zquXWzHaGwdkkLGHH+6epGYEnownWqZzRq/VAhvlVNi
	QAcai+lKYAeXQBpEFHbHfc5uUDGgi9BgF1NRX2YtB5N0FTixiEbQBm/9NKhilHAnXWT/fNLKwNH
	80sdZ96flGinaSaW/JSALEEbmKFQhwtUPImZ824SuWDskrIKOArCKub0/SHU=
X-Received: by 2002:a17:90b:2f0f:b0:3b5:32db:11b with SMTP id 98e67ed59e1d1-3b86f6ce7e6mr5584477a91.22.1796897402380;
        Thu, 10 Dec 2026 02:10:02 -0800 (PST)
X-Received: by 2002:a17:90b:2f0f:b0:3b5:32db:11b with SMTP id 98e67ed59e1d1-3b86f6ce7e6mr5584439a91.22.1796897401796;
        Thu, 10 Dec 2026 02:10:01 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d398a1bsm3382830a91.8.2026.12.10.02.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:10:01 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:39:54 +0530
Subject: [PATCH 1/2] misc: fastrpc: derive DSP instance and physical id
 from channel label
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
Message-Id: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-1-6f6e56bac731@oss.qualcomm.com>
References: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com>
In-Reply-To: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_bkumar@quicinc.com, quic_chennak@quicinc.com,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: MKqbNIBwbwV9Lz0H7ooqeB0o8i8wOGTw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX6bu5RrSr7fVx
 +14cuFnu9WEzrgqhvBAYTzwK1e8FiHX0g0vJfglKCtRRC3ZTyuyUouHGFzgBONgzX8Bhl318EbZ
 zunN71amDOZ9NRRGjTJ8U7wY63clo3mZoPQZSF4EOt7uEnzFwccJM6RVPpscTKLb8LQppnobKyR
 cchZYpIOt6LJPHDZNWz4M5aac7OLOz5h+rNTACsJXD6H+Fg7nNPJxZjtCKPeKXMS5QdS4ZTH/WW
 oLP0eujljOY53ZsmVyKYgzOMBixTQZeS1NPqBTsteNiX+U6BLWyiQT2a9xpXFssJo74JiBcZH1F
 foHiPFIMAmHFx4nd+mXQSOMr4jElUZgUTLw19xldW6iEZmdh2KjeT+KSxKNHeOag6oCszvye2N3
 FPrepPbgFw6nAiYEhgVoaBx2Z/4R1+LiLCAMBE+1Igo3U5bcniYf28nzYMBT4cCzld7atRXkfgC
 m2Ah+cj6xIzkCyMB0vA==
X-Proofpoint-ORIG-GUID: MKqbNIBwbwV9Lz0H7ooqeB0o8i8wOGTw
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a7a7b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=RF9CBszA4H4nG2jVvs4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfXwULfwzEPwXxp
 VEB538Sgh2Nu34CESmyhRyPPD+XBBX+dY1JSFd+JARAQsulWRyoukINEv7OomIR+/lnIbgrAi4a
 OGPSM60oUqgsUiOvjFgH92yFvtuR9QA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100040

The upcoming multi-domain context feature needs to identify each
participating DSP channel to the on-DSP resource manager that tracks
multi-core clients. Two small identifiers are enough for that: an
instance id telling apart multiple instances of the same DSP type (for
example two CDSP instances), and a physical id telling apart different
DSP types from each other.

Both can be derived from information the driver already has: the
channel's existing DT "label" already encodes the instance (e.g.
"cdsp1" is instance 1 of the CDSP type), so derive instance_id and
phys_id from it at probe time instead of adding a new DT property.

fastrpc_get_dsp_type() only classifies the labels the resource manager
actually supports as multi-domain peers today (cdsp/adsp/sdsp); any
other valid domain label gets dsp_type 0, folding phys_id down to just
instance_id. That is intentional, not a collision risk: the multi-domain
context code that consumes phys_id rejects any channel whose phys_id is
below FASTRPC_UNIQUE_ID_CONST, which is exactly the range dsp_type 0
produces, so such channels are simply refused as peers rather than
silently aliased.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d..b5acc37c83 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -340,6 +340,9 @@ struct fastrpc_channel_ctx {
 	atomic_t ctx_seq;
 	u64 dma_mask;
 	const struct fastrpc_soc_data *soc_data;
+	/* DSP identity used as multi-domain context peer-info, derived from the DT label */
+	u32 instance_id;
+	u32 phys_id;
 };
 
 struct fastrpc_device {
@@ -2620,6 +2623,42 @@ static int fastrpc_get_domain_id(const char *domain)
 	return -EINVAL;
 }
 
+/* DSP types as defined by the DSP firmware; used to build a context member's phys id */
+enum fastrpc_dsp_type {
+	FASTRPC_CDSP = 1,
+	FASTRPC_ADSP,
+	FASTRPC_SDSP,
+	FASTRPC_MAX_DSP_TYPE,
+};
+
+/* Scale factor the DSP firmware uses to combine a dsp_type and instance_id into one phys_id */
+#define FASTRPC_UNIQUE_ID_CONST	1000
+
+static u32 fastrpc_get_dsp_type(const char *domain)
+{
+	if (!strncmp(domain, "cdsp", 4))
+		return FASTRPC_CDSP;
+	else if (!strncmp(domain, "adsp", 4))
+		return FASTRPC_ADSP;
+	else if (!strncmp(domain, "sdsp", 4))
+		return FASTRPC_SDSP;
+
+	return 0;
+}
+
+/* Instance id is the numeric suffix of the label: "cdsp" -> 0, "cdsp1" -> 1 */
+static u32 fastrpc_get_instance_id(const char *domain)
+{
+	u32 instance = 0;
+
+	/* Skip the alphabetic type prefix, then parse the trailing number. */
+	domain += strcspn(domain, "0123456789");
+	if (*domain && kstrtou32(domain, 10, &instance))
+		instance = 0;
+
+	return instance;
+}
+
 static const struct fastrpc_soc_data kaanapali_soc_data = {
 	.sid_pos = 56,
 	.dma_addr_bits_cdsp = 34,
@@ -2785,6 +2824,9 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
+	data->instance_id = fastrpc_get_instance_id(domain);
+	data->phys_id = fastrpc_get_dsp_type(domain) * FASTRPC_UNIQUE_ID_CONST +
+			data->instance_id;
 	data->rpdev = rpdev;
 	dev_set_drvdata(&rpdev->dev, data);
 

-- 
2.34.1

