Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521406;
	b=1nOQZ8pTOKcIxPqcExDElgm5wBWJL0a9WBTvL0i4FQ2YQRD+Wnz+00P4Pl4WqUcbH6Dp
	 hyWF1BVm7G9tOeN8Wtrq2HAaCSXaMuV/3QLigHoJ6iCy0irJOJFvB5K4zCfcBoBgbEepP
	 XznWo7M6D9CzuZC4jFmhYg5fV5/wg3cPTqaMwHk4cg2hI03H9kihn/dueDuyix3Fp+BSc
	 7lqJWe1rCYdx0STCAqh+GRqlGhrxrHuOq5xtTOUD+zKkwt0mgxpM7TW+2lQpZ7AbpaLFN
	 vmjzkn5Epp2S3dDpG7JKwfnant9nOP9wXBTBHo67+mG4WbiePQI7yIOwg5ScDK3dsTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=;
	b=zM4Uu2D6kxhPZF6n6nBipB/wH1MEhUO3DsuIHeSv78q7Dhma9NQ+T6r1ABfH67ymw2Ab
	 pmdU6lyXZZAwZbqxBe46thGgnxExWBM5pEBZyF1/hc+bl2WPDqLZXrJftsmvapJ1h+31X
	 INVXA/t0zK8re8OoIQFbr7gcH7PR1P5RnnLGZgea0qoCURrWe9MClOpJ9lS3yzKs33psU
	 Am9WhxaZFUpweHwUXlggHyzYwU6id8HtT05/MZfXgWthlDu9Of32xf9MqO2i103n9gGPz
	 wps4pJJEjjOJ1sZkez4/TdH2Lit3/QGUmTCmZ8ZS/1HttrzmHbucctpRDkQaxZNig7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Q9zqJM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxeysDpu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A40F606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A40F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Q9zqJM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxeysDpu
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFBANa3796378
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:30:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=; b=K6Q9zqJM3DoSOO3J
	06UUGbvP7WBwEZFiIoILj2zyG392sutToRI/soCJAZ7US+lMB0wBMpjc69FABUXk
	bz9S7ZGU6o4Nwyz00lixcObEnfb9gOfIXrwIYfDu8MWjUsxUzhvRwohc86v636+e
	MMb7xblc+W5lm/nsmnq8lYhQlxLj8T3Vq08rgqCxjARHngVaz5qK63a8ZrRbjh/4
	gHSMJvTtk2gQrzWTGGlZvxoVs0AP0Gqer2sH8Zte8tmHlSxCBx+zw0P5MWc0Utup
	eH273SKfNGsqkh6AeppMgoTcL7W75m7XXJeOfvj3Qp09TmG5QQ2y5pMVy6XMFnqQ
	iGuKaw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhwj7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 15:30:05 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc36b97a77so112152137.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797521404; x=1798126204; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=;
        b=bxeysDpuTVzO1d86tEkP1oMYRbasjjRFkACP9U+7cQFlE7zZ1w0+ZWFKbuvogMNpWe
         Xg9WlnrhREBu0ke28DZ5x1TWefARwGmgn4IQzhDhbmeQhcQ8uyBvMu3QoANq0NS81k/5
         d9x8FAg64ZtlU2uYu1bM6rLH/R5rWFC7g/dyky10lXe1v37XuKw6mruqdfSzUY4EgF1V
         m1T66fdEkaOrMpjWhpseWsLjoGTDUib5P3j7YM2/ui07Qg7woxehLGgyYBZHdE1Sz4dm
         1FfFlG74AF8xcxV28ERsZ2dcGBEUftNYejh/BYnIu+Uiuts0JujkUi3o7Zzk5BPAdLJp
         aAmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521404; x=1798126204;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=;
        b=fohqMcaNQaTvK6u0OdQ+Lw4SjsotqgVcJQfqySEzIv1kT6jBkuccFHGV+Mdr11XyYW
         Jk2y2eIIIH891nFVTX0gXwqVF/I1DANtM9cJ22O1mPvWdpQsOKVJzT4XpAyoh+6rGet5
         kyIin6vdg24FNJA0NVMbNGUiEhprzpRMsvvn4GTacqm9NRSvjcz8bPt+3Q2gIDDQ0pfz
         n6TLi8N9J1th8xV/ZZjZf47RDnVKwoardfKUFcWyHI0EtfOnWPn4Gv76zDKBw543qMY3
         Fj2d5Dd0nsz8a18yEF2zBHBl2NUqopl/VAcqYf52+0NwhCsuo5RGEK5B92G8bglheFV+
         8eow==
X-Gm-Message-State: AB4q+uEZPBwL8clvQEpLcR1bBwIB1OSJk554HNfqs1cKGdNo0b8gc0zo
	cjnJlHLEHx0b4yQ+AzzgwrhhA0hLoMPZ719eKXMLpLBfTpRLmnJcWXoLK0ONlMJ8z/akV5GUSCm
	E8hjTgDclxUlPnbvbLdEL+UqcCIhOzBhUUDf8DHL2JYwtxP1WOtm/H1PSbDHoXcCBzQSx
X-Gm-Gg: AZFdTZcmWSl2LxGZKjwjugXBGcQpgyn4FQKHUu6WokO/Igx6eX6D2E1ROYkJOJBbcuV
	gKqhRjV3m0PzM76shZoQvi8XNMeeTXRQugbPmKTZtGn9pHniRuFy+92uLkf4Yxb3/9UJ6R0XgfP
	qXlm/EsU1SikR5tZWPxrSV9kl1gQg3b1mQbyHggBv3SqEaH15gwiBQi2WYlR3awVLsRB1MbIdZH
	rE+WYjmNKGPCXRAW0FUBVuxkkTd3ogdQi4dkCsCMWDEM2eSzvvRghuIq6L96iPXeuZCaYMbmg10
	xyFrEHvApOdhozGyLApGxNY81FQHQqDZmQeXkKSM/5wIrUlu3Xtrcz212O2HLZ+LUbvCBozBaFl
	WPQVXgvNN9R5dMgCX2SLL1iAflUAvKP44VO/UUGDqKa81b7eSjf3HvIuLzMmS4AyJX0vk5CGcVD
	v6xPi2PK0zgcpZR/l4D/aZnnbGQe2N+bgLVt5mz3Ki1uXnWEvWQdqPqdk37dv8SdJEor/FExZEy
	w==
X-Received: by 2002:a05:6102:3907:b0:7bd:732e:c615 with SMTP id ada2fe7eead31-7dd6c1ec00bmr995091137.26.1797521404150;
        Thu, 17 Dec 2026 07:30:04 -0800 (PST)
X-Received: by 2002:a05:6102:3907:b0:7bd:732e:c615 with SMTP id ada2fe7eead31-7dd6c1ec00bmr995035137.26.1797521403570;
        Thu, 17 Dec 2026 07:30:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm263171105e9.15.2026.12.17.07.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:30:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:29:57 +0100
Subject: [PATCH v2 1/2] misc: fastrpc: don't dereference the user from
 dma-buf callbacks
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
Message-Id: <20261217-fastrpc-uaf-v2-1-e2a0130694cb@oss.qualcomm.com>
References: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
In-Reply-To: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3379;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=odwzoqn32yUqALZy+M43QyxnF3MgvWfUflpf3LPRk80=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI//3vzhj8ts5f9yGa4axUZtsDogq1OBIAciUb
 5uOFmwH8NOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP/9wAKCRAFnS7L/zaE
 w7z3D/9+E7AYRknjjPLyhMVkvJ6Uv4Mp/2o50qFdmT6qcUmAIHl8ukkFNlwDkuMh8GEFSXoyu08
 d8amWs4Z1Me0RLZc5SThYvVnssXqg3qesI+1zzJQXX/XhRn6fJtO228BMCsZmYFOCOpu8ZjLt02
 oYOCEPhOhrxRaa9Ey0yeSJwzCaBgqjIlVxGh1PKtIDM8pTsLfqCnTPIHLwSdsYZ/1FaQWFOZl4U
 KUXywVobRezMYqGmo/wmbXo8p9uu5AEX+mc6cDzKfkxZ88J7fKSZjAfHfhxXsyO61rDgHyl6vpQ
 9MwNh2NWaXVDP/eT7ORKOmTBkgC99z1PVfEcyjgpdmQYaIGQVHH/SpBn18Vnb84PL8I+1Hbxzu6
 B3ydo9rtX5neN83vznqVwP4w732SRHr53MuJF6SpA98i/JBVVtquuSkJ/yw9JD0di+KqWXhDX76
 w4EJyF1wr1y2R/yIcMsV7/z0rDU6JVrQ1fiiy/ECTqyNvPphq9eM5Z4q1D5avmo1W1W9hWbEtxc
 LMRMIogPu4A/szIN2Y1O6Qqx4d7AM4QEFtKobpGT+QUo/KXEV/i4iqQHdx7fYXX1Et5kkctSXBb
 yfCf3V5CyN5N5bhL6/drvVIBKLqZBk9wsScOPqgj0I5TICEiozhd+8E5N1Xq42QJywXHwaOtqVf
 V0QrABKp7jnhUqw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23fffd cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=sVJV-TE3xhsmMhPTuKMA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX23MIIk9zuH6o
 KU3f/3oKHkSwQzWuGF8s9WNdh8x3gtocyJIJ89uCbpEWbHZTBkKrUaDqgF5zys0YgzJ0ri7PgH7
 vvpct1IUXLXPokNavGm6vJIbEVbabYg=
X-Proofpoint-ORIG-GUID: EwCvdBTt-Mgsbp4WXYZ4SoGtNqFm-GIR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfXwfAqtAu2eDtq
 lIdchJ8+x2iwIj0i5j+oajbZhamiyhdBDhnmwrfaEQ49AWFdhfs3INnea72yUYSn6sJlkm9CGC5
 OL8T1atHN+Oay/sbSEtO4ZXlaatQOkW2Ud9ycUbrPw0mQBLomtEtXzuftuJoyQGrWozVDShk2Hf
 rzbjWSAVQ24yR8fmQNaN3+09KGPpFC3a0lYh8bA6WtzwKKgXEfRxYg1upyzPtwizsEioskWjKJS
 +UtSSGqrZf+SndzbUmO3aqtnT17XT6ae9XindN6LyPCXSqNNPDcRWBOBny6Zm4CnGjgCSZOpSpg
 mwVRy4lg5VxCC+lkB7AXhlD+OShhBlqhU1hDIGW5heGkkLvlY7qopSWepobfb2p8LiIq5di0UKP
 87crsCNz/2CDTgutNkrUToxXmO8/EycynvxZl3JBew2T/K2O34Qx/+m2j6Vn8STs2bagsCOGdJL
 eqgSqQMjtnH3NqFjj3g==
X-Proofpoint-GUID: EwCvdBTt-Mgsbp4WXYZ4SoGtNqFm-GIR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061

Buffers exported with FASTRPC_IOCTL_ALLOC_DMA_BUFF dereference
buf->fl->cctx in attach(), mmap() and release() to strip the SID from
the DSP address, but the dma-buf can outlive the device file and with
it struct fastrpc_user. Releasing the dma-buf after the file is closed
then results in a use-after-free. On Seca this oopses in
fastrpc_release() when a CDSP is stopped with cdsprpcd running.

Keep the raw DMA API handle in struct fastrpc_buf and use it instead.

Cc: stable@vger.kernel.org
Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa8e18f95c72db4ec6ef8933a23a1..b93d441ff033a3102068490f46d9d08c0fe8a0f4 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -232,6 +232,8 @@ struct fastrpc_buf {
 	struct dma_buf *dmabuf;
 	struct device *dev;
 	void *virt;
+	/* Raw DMA API handle, without the SID offset */
+	dma_addr_t dma_handle;
 	dma_addr_t dma_addr;
 	u64 size;
 	/* Lock for dma buf attachments */
@@ -375,14 +377,6 @@ struct fastrpc_user {
 	struct kref refcount;
 };
 
-/* Extract SMMU PA from consolidated IOVA */
-static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
-{
-	if (!cctx->soc_data->sid_pos)
-		return 0;
-	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
-}
-
 /*
  * Prepare the consolidated iova to send to DSP by prepending the SID
  * to smmu PA at the appropriate position
@@ -486,8 +480,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -511,7 +504,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 	buf->dev = dev;
 	buf->raddr = 0;
 
-	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_addr,
+	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_handle,
 				       GFP_KERNEL);
 	if (!buf->virt) {
 		mutex_destroy(&buf->lock);
@@ -519,6 +512,8 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_addr = buf->dma_handle;
+
 	*obuf = buf;
 
 	return 0;
@@ -890,8 +885,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -939,8 +933,7 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle, size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {

-- 
2.47.3

