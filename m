Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345331;
	b=wUcA0hE0klGDtEZdYkFLoJy0txqjhbi1IV2EQSCdFSWINozraaY4TdcLxdNpbAumtr9Y
	 oCik8qUYhh1zAVlszeZrEV6rs1u+/A1JE4BI1tJ8oDOVLSGPQlJeUUh5agG4HkOjzeua/
	 5dBPmJGU6/RYIohPeSu31EEluZ0fAGLydDZ2jrYL5DYNIGRJ7OcHD3+Csa+Mkd4P5y+ie
	 ZM0D43t3BlBj317fBk9x0tP6HwOI9Iug/ig80z1eLVYrRifqKm9thjwsNEDFIF1T1oqbT
	 3bITvDKct7EF/wsLzhLI9gZFlBM1lW/TliLp09QUbIlYOotogEkkRpKn4W+jLBLWcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FFiMT4N5hQzXfzSB/095j4mzNzxn37QVGoI3SnIzjzo=;
	b=FqzliPL1Gtn1YJIeGO3E/fIiGuAPXUoBOyGDfheNm5IuiJLKMgx1clc+DmukfD9BOhB7
	 NNmWgkY/c8hIzD7YTh71M9SA1F/btca1802zuavp8qz9HB8YRS+XDW/CbLa4I2lxIOTwp
	 q3eQU0VVhNMu0iEKCEeMAqJ/Q9P7RcNCWjxssqfTXtPzv5pbFoyPVXk8Mthur33T2cFbZ
	 BsRd+RvWv4N+OF6vX8OVwHs3N6/YWYydmrQQvZdlp8+5tgT1ulr8aZLVa+H4UojVZl7Lj
	 a0+sXKNdt8QFtsYCnyVTRBJun+4pZ59Yr398ODEQihCHFszIokXc5FcKG1afvLeJPTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="B80Ye9/i";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7oClhqP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACBB606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B80Ye9/i;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7oClhqP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0l5cL2400836
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:22:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=FFiMT4N5hQzXfzSB/095j4
	mzNzxn37QVGoI3SnIzjzo=; b=B80Ye9/i0lZWdgF2d859VqN/o4lkpTO7ZRK41u
	+Xy7lpnwVlburH1EgMmnoXFx7RsjnqRPMH/b/2PmYWgVJjIci2HLJw+a7AJ9LyyW
	lFMkkbJaA0an5doozdnZNAoeUTPWjFhWNOXg+62kHxBAjH0TU+9S0R6FT0DZy34y
	eCQNDRjp4aOvNAszrBnzaUIoA3zU3bbMYDGxQRWeUXJXthM6eOvj1XuOy6BahqN9
	r2nA142BFzs8ryZ+URwknYxibkd8/gpJXXdmY6G2gqN0k9O7QOR6nym6et5Qq53Q
	CnZLIoifogHpyZPQTqJHE/HtmUJkxnMSMqRLSqfo4+qmKVsg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7huec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:22:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95452706a02so495748485a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798345323; x=1798950123; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FFiMT4N5hQzXfzSB/095j4mzNzxn37QVGoI3SnIzjzo=;
        b=M7oClhqPXfjkcQgu4vxneIAq3aB33KBqka3OwtTPds4dFEJHdFl+vCrEyDoJeycMA0
         pJ/aixTAYF0cCWcOOPxX2ncMRi1NoXgLrwc2Qk34VVnEA0eAUUes/uEb755BGA/koxwa
         1Yo6NguL/cFQz7aysOHW7vqhgUfAOSknjBrDlrbPbTFi6apXcCyy8swJvE4Ye08F9F9z
         zsY6caBLObCkw+LF4HXyKaNVvLT37Y/G9xDfeTSUbrAPSm4dWw9ug3et+vG76/Y3YXOh
         r566JDP8JF5qjMH3Ezfupy0m5OyB6DSpBTMxY7UwYg80gYG1MwN9/TE+FglNCEtIylUo
         E5Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798345323; x=1798950123;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FFiMT4N5hQzXfzSB/095j4mzNzxn37QVGoI3SnIzjzo=;
        b=pNvsGHvF32Ig+cafsZBX3+ulLtqmkXHivtnPMlNTXeHihTLZp7zunh9AdRWuco8Kqu
         iCUuCPy9+OJ311C5b3MvmxF2sjzbmQIsYJqp6eCcr9zcI6/7WY1poe3PfTFFBTgeGaHB
         VGrgvhS4dnZjIxMEfnEHiohigzXJU9xCx3gYU2uopVa3SbOghgnazrwgoH400P58Nmms
         q3o8vaY5sP05oE5eHlZXsWXtAq/V2enq/MtE3/ADjcuatkigBByLKKE21eY/1JL2Qqjo
         UMRQ12nKmtpnSdgEK78s8Zhz3hiHRHNUVkQRA7wSWTjzmuR9/krjthTwR9cpV3V2LS5J
         CKxw==
X-Gm-Message-State: AB4q+uEESUhQYJF51tlMZXG8daSGqaBjyChokid2Zd74IbeyxamuZKcW
	aPzGlOVzX8C8BgghItR6zePjiUCVbEKRiU49wal1l0n9yaAQYpOUCxZEHIMSWnMG6SFAOJ0Uvim
	n/SDKJrV4T6e83Sro+5FNEbvPi0cWkV7xRExFjO0V8yhCbom7Ow/IBU/xlI1jdb5sUIM32lO+jo
	HHgSg=
X-Gm-Gg: AZFdTZcsTHFNLBxqcC0sZxkW4SwIb73LkFv6FTdkynPfrOqmOItcczbjUk+1SMCBIjm
	/qzD117E7ApkshNnkG19p4YCkQzPlwjvpf/RZKIN5MWiQFiNl/VJcJd1PnxzxRq+c5hosG8DFVf
	xbfI/SIJRFkxtf9L9PtSHK5vYsWHQXM2OKofPZp5kFbcYZXJA7tRxAiTvrmv8xIZULec3vQX+fa
	NhTq4nP9Z5M6SE0iAFPMcq1AlHqNwaDJ56vWpGFtrZJtfre3KoWIloUAmUusVpshQmTufZKWES0
	1nSGepqRIy9CkYA8KeoUgUhHFOSqc+oRr/sFd5uHOq95oXOS+e3a+OAMVa+PI3Bp/Aks+WHlHmh
	uwQPUoi8ZOf4ugXwMkf3y36O4NR3mSNGvqBDnKKgI1J0rcu4/9Db2iqDEaUoyzo58C0cYlm6/46
	G+7oKRJXYtnlIFKCKRJpk8DPI095roCfku3OtkhugXU9/00KKrD5fyLoqS8o1kBwOb8LSoHCK5
X-Received: by 2002:a05:620a:2981:b0:93a:11a4:223c with SMTP id af79cd13be357-9562983ebebmr2786953685a.9.1798345322938;
        Sat, 26 Dec 2026 20:22:02 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:93a:11a4:223c with SMTP id af79cd13be357-9562983ebebmr2786951685a.9.1798345322439;
        Sat, 26 Dec 2026 20:22:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d880b3fcsm1526297e87.40.2026.12.26.20.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:22:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 06:21:56 +0200
Subject: [PATCH v2] misc: fastrpc: Sync mapped buffers around invocations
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
Message-Id: <20261227-fix-fastrpc-v2-1-b30126789f57@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGOSMGsC/22NQQ6CMBBFr0JmbQltpIAr72FYlHYqNUKxA0RDu
 Lstbt1M8vL/f7MBYXBIcMk2CLg6cn6MIE4Z6F6Nd2TORAZRCMkFL5h1b2YVzWHSrLGNQlOVHZY
 FxMUUMMaH7db+mJbugXpOitToHc0+fI53K0+9/+aVM86kVFVt7LmudXP1RPlrUU/thyGPB9p93
 7+RoxawvwAAAA==
X-Change-ID: 20261210-fix-fastrpc-9f9aed75be50
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3598;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=w74dSkACajMBgLbKr4wxQACYounTvWNyuLcVdKOCYog=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMJJmA6wScZqyW71iuvXuTu3lCGJPQ/d832sgj
 6Nn7SDVKW+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCSZgAKCRCLPIo+Aiko
 1UkHB/9V7jhaf+eEfL7MGPtX6DpXeOmBViCnVsKTXVlmHAz4l12M6t11LmEKc1F5iU/DQpX1lzZ
 GPQHbxIakLIjuDGLwEv5OjqgKXIIISxI3J951S7MIjP3ycs9MbSyBNzesgce7E9UpmelW1mMTzB
 qNnqPZRNHecQMdPvb3eBpEudndzgARvgA49ZL9myu5UhMTwSrQRDZIZtBAXmi/ppf4WI0gpWk1D
 D83rD0Qg2MfnJJ3fWrWlDMW0Si30+UPZRe7QPupTsSyrTfdb2LaENX960SfNQz40jAQN41jkglO
 GTlftdPL7ck2cCV1HsPZtDpyCkmlS2WSpQHHby9t11XtrLOL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 62Oi3HueSqOtDxs2_Qy_691twm-TntMG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxNyBTYWx0ZWRfX4MfxXK7wN+/5
 BHcKD0tX/H80RVVV+YL5taThHbM34vUJeLJTAvq1D3NlVn71N1iyZEA/YqgFDFu7mKtWMX/o4T3
 snb3BDClendHH9zmbc+TkZ1w4KJ8/ZY0RUAeZxdeacKYBx6Nkk05PhBJ1IzDWs+lcYhgai1Rtmj
 NIgCNMDbCKcYh728LvGknVygk/slw8M1pY/yB798/OanqaSzNo2DtM3y9A6y8y0iysehxPnEwoQ
 x0lNAGyVmiRIsHn7DPXwJyEWprpY88aQz8AZ6RIbBW08A7wdUyOkynbhtlbMcScuEp+eJE/N8yn
 d/K1nGLynVZcUsYJRR6ufLb5SCSfgCAj94m3NfUX3DD01C+5rm9HVXRaJLHzf9Vf0DQGdi84GWU
 eFUCTfEbU11bpl2Jk4jadwZLLW9Fqo8YtYgUGjDnGMup0dme0F6fvv7iqxAM7jDgZVq1Oviuxt+
 xSEoJOWzHBnOjMyor4g==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b30926b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=mYBcOEGJ3oNIty_88I0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 62Oi3HueSqOtDxs2_Qy_691twm-TntMG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxNyBTYWx0ZWRfX9b75oCtiff/H
 mv7ThCwXB0D6QixMuDE9qI3Iteb6swRcbAn5OKmGRclPdPSzfrm/uNSHZV2lfAQErn0l+WrFMY2
 KKUlPxqIUFsaBk4xEt/j0DEKQaavf3Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270017

Buffers passed to the DSP as dma-buf fds are mapped once and the mapping
is cached in fl->maps for later invocations, but nothing ever performs
cache maintenance on them again. On SoCs where the context banks are not
cache-coherent (e.g. QRB4210) the DSP reads stale memory for input
buffers and the CPU reads stale cache lines for output buffers. With
cached system heap buffers this corrupts the reverse-RPC traffic of the
default listener: requests arrive with garbage lengths and file
descriptors, and the sensors PD fails to load its configuration.

Marking the context banks dma-coherent is not an option there, as the
DSP does not snoop CPU caches: with it set the ADSP stops answering
process attach requests.

Let the exporter do the maintenance through the dma-buf CPU access
calls: hand the mapped buffers to the device before sending the
invocation and take the output buffers back once the DSP has replied.
Secure mappings are owned by the DSP and are left alone. There is no
partial variant of these calls, so the whole buffer is synced even if
the argument only covers part of it.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Sync through dma_buf_{end,begin}_cpu_access() instead of the DMA API on
  the imported table (Sashiko)
- Sync the outputs before copying the inline ones back (Sashiko)
- Skip the output sync after -EPIPE (Sashiko)
- Link to v1: https://patch.msgid.link/20261210-fix-fastrpc-v1-1-66a78df488c9@oss.qualcomm.com
---
 drivers/misc/fastrpc.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d75..42a3f731fa24 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1157,6 +1157,32 @@ static struct fastrpc_phy_page *fastrpc_phy_page_start(struct fastrpc_invoke_buf
 	return (struct fastrpc_phy_page *)(&buf[len]);
 }
 
+static int fastrpc_sync_maps(struct fastrpc_invoke_ctx *ctx, bool for_device)
+{
+	int inbufs = REMOTE_SCALARS_INBUFS(ctx->sc);
+	int i, err;
+
+	for (i = 0; i < ctx->nbufs; i++) {
+		struct fastrpc_map *map = ctx->maps[i];
+
+		if (!map || (map->attr & FASTRPC_ATTR_SECUREMAP) ||
+		    !ctx->args[i].length)
+			continue;
+
+		if (for_device)
+			err = dma_buf_end_cpu_access(map->buf, i < inbufs ?
+						     DMA_TO_DEVICE : DMA_BIDIRECTIONAL);
+		else if (i >= inbufs)
+			err = dma_buf_begin_cpu_access(map->buf, DMA_FROM_DEVICE);
+		else
+			continue;
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 {
 	struct device *dev = ctx->fl->sctx->dev;
@@ -1293,6 +1319,8 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 		rpra[i].dma.offset = (u64) ctx->args[i].ptr;
 	}
 
+	err = fastrpc_sync_maps(ctx, true);
+
 bail:
 	if (err)
 		dev_err(dev, "Error: get invoke args failed:%d\n", err);
@@ -1312,6 +1340,12 @@ static int fastrpc_put_args(struct fastrpc_invoke_ctx *ctx,
 
 	inbufs = REMOTE_SCALARS_INBUFS(ctx->sc);
 
+	if (ctx->retval != -EPIPE) {
+		ret = fastrpc_sync_maps(ctx, false);
+		if (ret)
+			goto cleanup_fdlist;
+	}
+
 	for (i = inbufs; i < ctx->nbufs; ++i) {
 		if (!ctx->maps[i]) {
 			void *src = (void *)(uintptr_t)rpra[i].buf.pv;

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-fix-fastrpc-9f9aed75be50

Best regards,
--  
With best wishes
Dmitry

