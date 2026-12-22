Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932305;
	b=DhkM4LC9PGjgZE2uV5/2747q9Ol7vvAP6X32sqbWIDoTh0lD4ixYXkpXr2+O9bX2vG9O
	 dOYhT++WWpoeYdwRmhCeRVQRGqm0KksaXT8iox/5tHIV+0pUPzKejwFkv6amKS2msIJZU
	 fTbkDzBQMHGw2wfrpBexgk6x04woVaGTyKZoeiHfxu6+zyBvcMQs7GB9Uuh3JVhP33eGN
	 FbK6gpuNOpi95P+JYUWuQNtSwb+pQCEBfnVu2q1gIfHCsuF8++IzSyc+UthZ2exzoF+to
	 uTnJsghDbv/PbaEvVVZUedCVB5/ChS3GPzKBSZj4rmGAGyJ6jbXA8GEaLHVmpjLVBBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
	b=voJxi3dlO8w0+SKr1kOEHhytGFzS1EjuXKS3q5mOhDCHOV1nE8OF1axQbskJPDdcrUCG
	 XcMMmr5HcJxKdJgc7UIthZlP72QLgwhOCTGBBpY4/EwNAT5SXy0LF9GcrYKByKc/UGArv
	 nAyrBynVJ6X0j9iiMjKXhzUYWE6aBdJcFy+iUVg5ddPDDEEUfwxF4xykrwPeBVpXGc+5I
	 VHNb2LvI8r6zOt5dqDHIyPb72zs9CriDC76xM9AbuZqjY97sJ8JC2xalR9Ifqq9kboVNK
	 HqFaWaYUmKwh4c/wDDa2uDUR6El8p2xGHQUA/psW8rAa84bMBUbNUii+TTub2SA4AKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="R/1Yvaxy";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWjR5elt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB2D606A682
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB2D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R/1Yvaxy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWjR5elt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BEAb2023099
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=; b=R/1YvaxyJdkTOHRZ
	cHFxla6a4QocNdpF+3PZWB/v0DgdH/04f6hNaq2GT0RpHrPpqPj0eRJ3xV191+Kp
	jQr3oaUdvWtS807q7bd/J9tBElrl8V6mhBYhNStxJHkYBHjVp9jMC6/LRdKCFa7F
	7DrP5o3q4MCTIz3Yn+gTKr7GJSS8EI7RwF5i9jsgJjOIQ7zYYDvBmKFAZNQxV/HM
	awowD74M0bTxr8lTCAy5jbN03M7bFuT/7yeIl+1j11oX1QQerZBXRD/NFbSaPCDK
	EzrtJ8igtZ5l00OhWER2Jw/K66kRIwGQGFVrNw33aaMrNGhep4vwRCsWiDlIMGFi
	PRq38A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat6c8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:38:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so77406885a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 01:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932302; x=1798537102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
        b=gWjR5eltp6i6DawhJLnVC+muvz6C4FY4bvqW7lgl151O9oko8F6TE317ztraJQpRIN
         1jQSZ7PZGwE9neGQssH2wQu/8g43mU0JST2wzUYvTecFpdb0zl7kZcw5DuVTHX2RDT22
         nFWENNyVUbuBK99iH1S0nV5BtAcvuMOZnyEGxDxpgshE2FFlwG5+FnE+xGB+kVqcgvyR
         X1iyx1adKpPhD8Y8EGogegK3fGVYLprX1SvWks5YnQGJSkcox4Fu2bBGf3c4OVKSzOzc
         1wISNX2LgOzEMgJ3oiZfybrK0zmdXiSheS7l0aeTqeyR3+M2uAJ/bqEFvsj/7aJGg1jr
         0e5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932302; x=1798537102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
        b=OnCUrVUVRZjgH2wko5SkdCPcHqk7c7hKgNm0HIMVnqAjD+x9+L3Ntdp8B5zTQG+DgN
         aFX4UyXRLHpDFzfu21BO+YIn6f1M+8hF+5l9gjLOS4KFlJFcwWmWXQGBY5n2wW3Lrqld
         STU+tKRc98S9n6Erh6ecECh1nvYrn3TEY/fK4j0AtXZQHUoXeZX/UlIwuPDNFMMFZIIg
         uCwKCSjg7VznNU9ybWC7LhK64I/tp+0QqPXK3LLtM9rI6TfS7dlgGaMASv+i+tldOHWX
         6k9gCa8iG+fkXtZYkDnfkMKPVcxhbLpTo0DV+ob2k4jq/sqHLrq/8N3yb2+5jpipsHar
         Gd3g==
X-Gm-Message-State: AB4q+uGZD/s2HqIJIz00gi2fqtEUddMv6QT2KAmC96VW5J+EeYY6I1iR
	dq4KcTqUdAmgXxT/6+6cUdhiI+F8BnQKT3vrJaoQG84js58KXNUj8w5g0tbqK9AYaGkDT0cka47
	u06lilr1X5boldE8+kONtP5RTzBD41ivv8LuKqaBSJa7Jxts5VA0kmuyEku/fWRaQu4TA
X-Gm-Gg: AZFdTZcdFwWdWIGc8TMUmbZk/gfunvksZSWrjvAHPMtiPXQIi47zMWY3AsqU42GNP82
	s8X81eUNR6nR7aYBKBYP+RljRZ5y8JZ7A3c3FBV4fA9z5wTVKFMUKtzXmdmBsdPdJK/33wapef+
	iqzVDkXXX7R6zbMqibA2MNLU/9qxq3QEofImY2aScuEWXMNXJE+GSNuNfeqsF4V3uPV17r0+mjP
	Gu57fvRm/muSGz8JiVJpIM3ZXVwrzPS93tWoyfJ0lNcvbVzioREh8rWvzabY6oW8PK/WQ64LMD/
	D5GlcF4P8a9Iq/wPM0xZS6buNS9GwZ1r/UrdcCeKR/P+hvPSTDzAplSJGQGBzBce4E0vpDX5MIN
	dmau4ebrgrjdZ5WKwO+n5dw/aETHgQW9/VOBoyQVUSHOGV/cX4YqGalhmpKJQFoC7/KAQaro9dF
	cN1kOW0k6FmObZ7oNidBnGyZdV/l6ofzODH+Cw3qyZbG9SOTeyMLC0wSKWuydXQ0LXz+z47PfP0
	VuhBO0lTCmyWA==
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr214869685a.15.1797932302168;
        Tue, 22 Dec 2026 01:38:22 -0800 (PST)
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr214864885a.15.1797932301722;
        Tue, 22 Dec 2026 01:38:21 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:21 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:38:17 +0100
Subject: [PATCH 2/3] dmaengine: qcom: bam_dma: synchronize outstanding
 callbacks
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
Message-Id: <20261222-wwan-fix-remove-abba-v1-2-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Hongyan Xu <getshell@seu.edu.cn>, stable@vger.kernel.org,
        Zehao Gao <gaozehao@iie.ac.cn>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a450e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QDUUISKxfnAYl8vDM5MA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX+0QQhRER4ctE
 1gu1UH9JAkX0n+2QsizvQpEKITynG21qvgkf4neNGJJQdO1BYwvWGPQ3IACNKNwIouMZevNL7Pt
 zBaPv0FVVWFGAI7mIlQJHOj2BiMcbsagwF5NV9xZV4lCWU/uyv4rJoyYIiVfoPgGyE/Vt7djqd1
 gv7SgAm//V48/zgRJxDpdZmpzd9YuZnV7W/xqnJ7k5o9UKh9U9tYglSw25DaosWFVFRryqqaTn9
 3Dyyyci4sUBQMie8hyVFaCDn+tr9uWjNoQ9BoTWlsMaxvvKs9DM9walCz56xGcYsKbHJ2/q8CRW
 T3lWxxrDMz1CIW1GJotZDIewiVZAGLNpaPxtoNs+KZdjA/D4CTeA/fE6bmExrOAd+KGRm3RkAPB
 4KIl39itIyfnLSThm5ZADrcDj80BfLlosS2L5VYqLs2fZV9ub4tbUy/9BcwG6ic2MoVOozqc8wC
 EBFbgWVc6jcEGdMe+yw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfXzbJWYx9+aOK/
 v9rKJ3tDN0udgL0TnA0t9Fh4e7iZEt8Y19MeMa1TPu3XyAD9Ypshy7xgVCgFRJUp6PkLEYmsn60
 lfrurzi/9jivmFao6LfFqpLBa3S67hs=
X-Proofpoint-GUID: Po6bMriwyKitBkZ6lvMot5Ctq_fOVZ_l
X-Proofpoint-ORIG-GUID: Po6bMriwyKitBkZ6lvMot5Ctq_fOVZ_l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

From: Hongyan Xu <getshell@seu.edu.cn>

BAM uses virt-dma to invoke client callbacks from a tasklet, but
provides no device_synchronize callback. Its terminate callback removes
descriptors from the channel lists; it cannot wait for a callback
already spliced into the tasklet's local list. Likewise
vchan_free_chan_resources does not wait for that tasklet. A client using
dmaengine_terminate_sync can therefore release callback-owned data
before the callback returns.

Implement device_synchronize with vchan_synchronize. Clients must stop
publishing new descriptors before calling synchronous termination, as
the DMAEngine API requires. The BAM-DMUX client-side publication
boundary is handled separately in this series.

Found by the author's in-house static analysis tool.

Fixes: e7c0fe2a5c84 ("dmaengine: add Qualcomm BAM dma driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Signed-off-by: Zehao Gao <gaozehao@iie.ac.cn>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Link: https://patch.msgid.link/179474327837.103840.1575327107966587170@seu.edu.cn
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8..8cee883c1822 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -784,6 +784,11 @@ static int bam_dma_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static void bam_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(&to_bam_chan(chan)->vc);
+}
+
 /**
  * bam_pause - Pause DMA channel
  * @chan: dma channel
@@ -1359,6 +1364,7 @@ static int bam_dma_probe(struct platform_device *pdev)
 	bdev->common.device_pause = bam_pause;
 	bdev->common.device_resume = bam_resume;
 	bdev->common.device_terminate_all = bam_dma_terminate_all;
+	bdev->common.device_synchronize = bam_dma_synchronize;
 	bdev->common.device_issue_pending = bam_issue_pending;
 	bdev->common.device_tx_status = bam_tx_status;
 	bdev->common.dev = bdev->dev;

-- 
2.53.0

