Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053122;
	b=eQnKyEmQexctIat2C3tTiAnVYEBMG2Uz6Lw7QKaQJpGQVNaItDwqRIYNNi4s+yFg0epe
	 DRCCbatBKu07oG7b9o2sLQs7bb8BAfnfnNxYOCD++oRP9Oy/1zjszYyYALPwqFB0J6UG7
	 YrXIt/x1JtBGI7tt1s7DA33/S78DtRBnBNkJ2Cu7IdXn2uIHMW0I5tXlN6LX3wU2L6IIy
	 H5WIEH9tEcPHZvRlToYD3D5qyVVQRTupbm6CVhHLKh/4ynQFbTAqz0LGOI6+RePp2QzIb
	 dlnMMzcjvGheQYLP0zS7sGv7nbTn0KugcP2HFLJ5E3+sf1kn8YsWXAXv8b2w437ORRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ImRI4IkWxhqpeyjd1HaeGzn1kyFV03sFfmbnY+JdU/M=;
	b=RuwF3bd90ff9frAXhPaWi5di5Fy2hAA//+ltnW5MR9t1A2ddQCLo0bGg4PBEzLAT20OJ
	 J/f2qJUbQ+sYwkNKpb38UZAfd9SsSnAZX3fJ0mIRBPc2bqSMOK4yG2LOdlh1bxFonX4d0
	 qHi4ux/YTcQFRhp+DrBNV/yDZ/QdwOnvHetg6z8NXog/Evo4NSrVmUgTw2sl7k63A0Y+o
	 dk6qG1ZCQ6dLPX9H8WjxIylEyTyeYWTPR6EtA3LYJbNKwrDs1uR+d6zFmMw6aLlL1U8Tn
	 0s3z0uiJaEuKFoMcggO9XF6RqAwbBOwPw7MNMJu3pMezgrE0FphN3TC17FKchA11nXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7Vzfbdu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j/P1Zr7D";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFCF606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7Vzfbdu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j/P1Zr7D
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58a1a733748
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:25:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ImRI4IkWxhqpeyjd1HaeGzn1kyFV03sFfmbnY+JdU/M=; b=C7VzfbduTagr2Rlm
	Q4fgbSin041dctBCcjksYxeUJ+WssyX423w82TOpWoDeqrlSanAFyHKvpnRwbSR1
	BcSj7a5oAl9zHleo1nY4jnCCxBPOZtVoHcFJhVlhApWk7kvOyYxFWlaB14tm79Ej
	lGwdGE7O/NrCI5lO4PCUg2gxjhedVRxSPKJ5BaVvUhHvjI2msypVTsR4KH9VOxng
	kQ4NvNj+9h5cbmpyxQGvMWWKNtzFgUyrII8N+DWXpzzTI7r1S7SM8xtXWpkVoS41
	VN0k58+x76ZV/e33Qz87xUTI93hA7sSujyENwaDCggV0+YuyjPIhJMa5OTfCT5Wh
	MRWQLg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqr29n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:25:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so667370a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 21:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797053120; x=1797657920; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImRI4IkWxhqpeyjd1HaeGzn1kyFV03sFfmbnY+JdU/M=;
        b=j/P1Zr7D5dbYe6Ym3BxIhyfOdJkHGExKe1Q55f1IAfobcaGh0xpHkiuUtra38A2Xtc
         mZkqJ9hkBAYSj7nXMPPVsi9VZKutr3mvCRsshHxbA6XHOv1No2ViGCyz/IC+cQ7+rMg8
         d+y/x0Cq+T5yk7hmGPx5uAo0pMwt0KEBqb/AwFfsdkvHJ7oJMw3gNEq3WmOBdSxZ3oTh
         6wgSOYxckXxSB9neyybXIWssjf9WE+dydbI1mBpbJezwYdCG/tWN05XLigCOOqDWEFTF
         gcDQeFLYcgbaKXQZUxf4gr0gbjGlNLqTqORtiRvW1liYHTvVj8Ja3RHxNE1Abz1cDMHa
         C/kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053120; x=1797657920;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImRI4IkWxhqpeyjd1HaeGzn1kyFV03sFfmbnY+JdU/M=;
        b=Qb1Lywq1/lN37onr0108MP79jTLcK5/7cwwBMVM92L3qQ9vmsmGX1cN4bxpPxxYzTD
         ZuduymffG6ytkuVJxWS4twhTIAq7VIFntlnYIEoSvrt6He5RtEiqZAwB2PAsM0YSsDcl
         jWtsJiXA6tJVt98yuKO2ZxLzwLpUNs/u8IwSQxFnYoSyLg6Evmb7gACWU0wytkgBMyEY
         TLNFCuqXveE4TfSmLgiFJPvdfh5DAu15kz7/AORd5XlEcdPfCKsEmU62ZLa8y6KjNAEb
         CL0Rs5KBFMwCtrb/MNmf6ZZltQJrIgUqxnnjdTW19BitayE5cAu8PtAM13cA2Qt/3pPX
         /CJQ==
X-Forwarded-Encrypted: i=1; AL+hErESgokCnjVifwzV4CJyhDyBZPbX93IkPkdRvFCSb7T7V7Wv3+E3y+cg1IrWC5MN/INC8j0vF2+YemVe8I8L@vger.kernel.org
X-Gm-Message-State: AB4q+uE2oKsHZJ0gGo44IVfSPYQ6lcMjjYh5EPcO8OwYXPpEGf1UbZn5
	lnGLCuuPnYYKf4K5MSf5dsWqF96udU02ZRVbwM2os7hSuqlfa90chDY1qrXuizcd/jLe3Pwn9GW
	FsMI4uuXQtdfrO9ivngaDQmwQmLPR97eis52JzZ9BNIIuc7k2npaSjQo0+ymITUEjlj/x
X-Gm-Gg: AZFdTZe/K66scrJ3h4Qw09syaLX6BkRNISDCe4m8izOQJ6y9lNdUWHNjBuWSvCAwOPq
	0Mc1BvnB7Va1Cbm13EXfqqgorf3Gmz0fksao0gmdwwWosp7y3IWuZO4lFTHnk5mycS+r5Er7pRV
	1Qjwz2/OFT+6PMIeRaRmKCjs3i+BNUvmKVnpdaatU7EEc4TW7BWaM7oIOLxUBR0tplwXjrb2JKo
	FSYXKplTQ1O8lsuNdvEUq8NUGPChj+O7JhZP7IUSZTVny51A4FphEpIROjH8oyZyBbKDhegRPBW
	Zyli0rgQVPTPW4/v/dt2wcVy8UYM9qt+ig9L4PBNYszwKYhlKc2nqTS3+ZfeiXJNqgZHR09zHZq
	th6Auexibc3X4Qgs6ee+/amh7N6uyZOsOU0eqMjn8+q8Wa1OY/nYHDmljApw=
X-Received: by 2002:a17:90b:380b:b0:3b0:9fbf:894c with SMTP id 98e67ed59e1d1-3b8ba810f2dmr3768518a91.17.1797053120098;
        Fri, 11 Dec 2026 21:25:20 -0800 (PST)
X-Received: by 2002:a17:90b:380b:b0:3b0:9fbf:894c with SMTP id 98e67ed59e1d1-3b8ba810f2dmr3768505a91.17.1797053119593;
        Fri, 11 Dec 2026 21:25:19 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm6839613a91.11.2026.12.11.21.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:25:19 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 10:55:09 +0530
Subject: [PATCH v2 2/2] misc: fastrpc: expose unsigned PD node for
 compute-capable ADSP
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
Message-Id: <20261212-master-v2-2-b839181438ec@oss.qualcomm.com>
References: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
In-Reply-To: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, quic_bkumar@quicinc.com,
        quic_chennak@quicinc.com, dmitry.baryshkov@oss.qualcomm.com,
        dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: g95U1J5bmGx8yBVkoCIru-J1jsPtI4qz
X-Proofpoint-ORIG-GUID: g95U1J5bmGx8yBVkoCIru-J1jsPtI4qz
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1cdac1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=D5FXuUI4r6NMu6bcXxIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX+F15yaQW9NIs
 1W+dGs5IV41XpG0rV/GMsAWNf+B7VXKLZTW3Aq9awpTE0NFie7Divx6gzlOx5EoCbuXDTiGt84j
 rUXZNs7APzXbKjqFHm9CRDv7hLYtSdk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX58QP1w/vwwvK
 wyChc04755u3Rb3PAgEQpMwZqZF1jj7i1qihtyHggNJFbA8U0/24RuJUqirMYYILtbHu5H37sUs
 VivQuPPMkHsDLOp5Hu1c8L7UqMcmkNeeKrfwiMhJIe88Qx+qRt5C9/1gMYqGtnG+QgqwtGiq7We
 Wl2nc44GgFPdNR/SN6P9kAPAx0xqifpl3F17eFH8ADKbH48X2soxtoeKbrnOdy4yZ7NjWnULXw/
 tjyisEkM2OMt6zsYMGBfFjsM60O5YxPelLBxogpgS/dr2C/BTkf8uMQCa1GXLU0Pm0ik7BDTrL2
 lEsWLX4VErZg2tDuFm8fJOhjDSJrcdxsJpXByZqjOSYZZOz9W5FDAPa8Guh6aqGvI0OyJ6MQHcT
 frMgEQdWVffyYOm6TYsGpWXsBlp0ZgSmU0Kg74tKXVwXxgHaZ8FimRM6cYBW7NOvPqpCwQXU3GN
 RQGtwm2RpIW9eNgAw2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120021

ADSP running a compute-capable firmware image needs an additional
unsigned PD device node, same as CDSP/GDSP, instead of only the
signed node it gets today. The probe-time capability query now
caches the DSP's attributes before device nodes are registered, so
fastrpc_register_devices() can check DSP_IMAGE_CONFIG_ATTR_IDX and
fall through to the CDSP/GDSP unsigned+signed registration path when
the queried ADSP reports FASTRPC_DSP_COMPUTE_LITE.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 2c662d463..db4da8d95 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -90,6 +90,14 @@
 #define FASTRPC_MAX_DSP_ATTRIBUTES (256)
 #define FASTRPC_MAX_DSP_ATTRIBUTES_LEN (sizeof(u32) * FASTRPC_MAX_DSP_ATTRIBUTES)
 
+/* remote_dsp_attributes[] index reporting the DSP's image configuration */
+#define DSP_IMAGE_CONFIG_ATTR_IDX (14)
+
+/* enum dsp_image_config: values reported at DSP_IMAGE_CONFIG_ATTR_IDX */
+#define FASTRPC_DSP_COMPUTE		(1)
+#define FASTRPC_DSP_COMPUTE_LITE	(2)
+#define FASTRPC_DSP_AUDIO		(3)
+
 /* Retrives number of input buffers from the scalars parameter */
 #define REMOTE_SCALARS_INBUFS(sc)	(((sc) >> 16) & 0x0ff)
 
@@ -2641,8 +2649,17 @@ static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
 				    struct rpmsg_device *rpdev)
 {
 	struct device *rdev = &rpdev->dev;
+	bool compute_capable = false;
 	int err, i;
 
+	/*
+	 * ADSP running a compute-capable firmware image also needs an
+	 * unsigned PD node, same as CDSP/GDSP.
+	 */
+	if (cctx->domain_id == ADSP_DOMAIN_ID && cctx->valid_attributes &&
+	    cctx->dsp_attributes[DSP_IMAGE_CONFIG_ATTR_IDX] == FASTRPC_DSP_COMPUTE_LITE)
+		compute_capable = true;
+
 	/*
 	 * Duplicate the ADSP sessions before any device node is registered
 	 * below: misc_register() lets userspace open() and allocate a
@@ -2667,6 +2684,9 @@ static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
 
 	switch (cctx->domain_id) {
 	case ADSP_DOMAIN_ID:
+		if (compute_capable)
+			goto unsigned_capable;
+		fallthrough;
 	case MDSP_DOMAIN_ID:
 	case SDSP_DOMAIN_ID:
 		/* Unsigned PD offloading is only supported on CDSP and GDSP */
@@ -2677,6 +2697,7 @@ static int fastrpc_register_devices(struct fastrpc_channel_ctx *cctx,
 		break;
 	case CDSP_DOMAIN_ID:
 	case GDSP_DOMAIN_ID:
+unsigned_capable:
 		cctx->unsigned_support = true;
 		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
 		err = fastrpc_device_register(rdev, cctx, true, cctx->domain);

-- 
2.34.1

