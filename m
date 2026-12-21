Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843373;
	b=hCpzL2gdHFVSbYl62A+J3oBRWM7xs+7wajl8BZI5YLcRTE3H99NAfgkkUssf7jCKYcl5
	 h4edXrTF+QxvUtupcnLPtzKqS1tdHHu/PcbW/CmspQ1B48p1sgJzacRgCmDgM240Ga9Ha
	 jSoAISKyyMKmfLM88/HtxVQ4ZFNQl9KJQI+cxZBCU8z+zh6UxhB391CccPFqn75vq65M1
	 ALo9WVE2Fnwe7ewgw2G+j+WL+MY/qIpVJGBlGvCUSLvkm3zNS/+tiqs1M69uPCf9qwWzt
	 sda5tOSWgnpnRid4ApU+SujfzsNSn9QOA/s7VzWrrKNAs9y6Y9eUjEpZtpJROxALqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843373;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=;
	b=TACfcuZa0zGTBbDDUcv75h8DOraX8FFdaloYLmXoZH4DECXGp8dn6uBKii6MswhDthYD
	 bcRGBhVZEBa+kkqZ/ch7uMWJcXl1kZ4/4lLxbzH3a+/jgJlAeIaZdTSLgGoXxXHzpXDc4
	 Wd85riwK81R5l8D+5qDb4aXufOmoiCowuRSKh34bYkrPCRV6eHmsbg1Ysi6QYXYqGCnnx
	 ag6OlifNhzRpHU0KYDasEd2dovB67HW/WjoLYZC12LX+gj2bkcENy9s8w77/mv5WedSMe
	 kiXtA1NJJKN99hD7xaBg5VujVLGyt9fS56AKvlnxUt56kj5f294T2YVK41AsK+7DH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y8fwEpZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb2E0BLM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307A4606A338
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307A4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y8fwEpZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wb2E0BLM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pFMn4097363
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:56:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=; b=Y8fwEpZvkEnRVwS5
	0cdObNBC/Oi4oEYrAo6Z+Zrz6l+dzZZPD5Zs2zCv3tcMJpgMo4va/K6o3YSqLhTz
	5vGxvN8mJgo+/r9L0eh+fqJbejgzmwlZCHmDHLp9rqLH+F0laHTrVcgaxzyR2Yhz
	Z57yIsFlaIcnJMBvIYwzcu7w79qFfkD3tYKj7kqaoahPPF9QYct1gTgsnwLZMZbi
	RnvMEMbCYM6tUI5zASUBI20Ceo2UsyJpjan7wLe0EVr1raY+Dt1UqEy8Q0tkJthd
	cQaqtsIk6L0ZnKdDUBqZIiWRpeP/rOUVkXho1G55mzqnbrd2zI83vNod/LDfKs8m
	xcRg5g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0aec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:56:11 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f51aeea895so55966465ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797843371; x=1798448171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=;
        b=Wb2E0BLMjNsd4THba7gMH4QOdad0XRZa/ERjuJ1hroFNnYBA/yMVNPta44/NPeI4Kt
         aA4CdKakWlP2YfqWa2gmLYW6nh7OMb+Nxa3hcPGvAlTwV3kUTCD7lTMWFgc77RLCaJNc
         Vnrlkzeh4Tu88/NarwUZ4AmrLGhdogswiDP+lDAVujT3b7gl6Cue3YKaPV7gzgACUvTE
         rYZgFy8otaz4WOxlJ01dT/b8vi4bZrS1FhwBFnws7RIpogrDNbYl70pI8ZrSelRW3PMl
         wYhK0yywDwWeTSM921arH4Og9PBd9F1epJXZn83GTAjEbdB4pLidf7VtYUvujJ+qlyRz
         2dZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843371; x=1798448171;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJh/JCyMX09bsLOEIhJ4uWrDjejQwe9TDTpC76jqLa8=;
        b=V8s0TDV9juqf1G5c42kvd1LI+wsSB1cyKm9RTZ5U68GQqzz0P3OrzvMmeIdHeUU743
         1KcpSNiOvzXounIXbBEkYhKqj50ZfjKkS/N3UEkdHG7MzSH9MXWiYy73+oZd2r9chBU/
         47KoZvaXOGjQ5vd4sAFvaWKSY/0eChA+68q3pa6RcFovoV24XdZ9E1RWsZaTQ2DHYm94
         LSRHINjk2Whro+Bq+x0YxGrMUdiMqyYRAnmn3OpUHFVkEspZPtKBZ7JICh9UKKoVBKgI
         uPMRCODFeAbKJBtSkIZm26kZekcco+qETbqrnzYvGo7g5tGWLhYScjhJBqyAyN4GC7D8
         GwgQ==
X-Forwarded-Encrypted: i=1; AL+hErHVBRI1WUuSPzPCGwppDH4xq6H1hQeGXwwbyrUsFx5z3VTyaILeZV8lfQZur/63ICKbOOlH+ZrsIEZF/GdP@vger.kernel.org
X-Gm-Message-State: AB4q+uH7mYFDlYHH9rLB9zAKjgt8j0z32Mfr8nMkAel+GYeuAS0Y5Pp1
	wX2EApIhtMGrRJXlVNzeTxNtYifYQvHEQ98Yivf5+PCxQM+FBLHL1FtSWSmGdPEWqY0dsvR7BL2
	Z/zB/hcz9gd7hDvk6MvzKY8uEl9JIPeikbAk+sop+IbDlUuAUnuhGGgOp0LXqWaJ0In/Avibe7U
	RQqOs=
X-Gm-Gg: AZFdTZfsVlhIdpvEztVEQ1/jRziefOwrRJ6EfOPVZvE7yQxVE154Mbmn/mGP2BLa4Ej
	4TNgusaUuanMOPnfjIMnGzDvnJvujYBKnqxJtkk+Elz3w1v2fbuWc8rsBUthUAkq5FvUmA37FI9
	vudQBQt8i411owcnexrBG81PaID6ARTZhc1YMLHAM77QP/cghegHurZVxPKlJV02gGVBoYv/1mG
	poxU3Go4IoyoRKfwdHsIGT2i1qfrwxTVDMaWlu9fHYgXTXbkbxpZsnnuiHCG+ey3dbjOSinF5HL
	fozqDdJKCiO72ARr4uDwkDpkuNbq8xtB5yoBy7PXkclLdCEFrS/gcvEpnthF03PhFXNskH1M1R5
	eStMWy9fXz2wjSr1HueB3cd1wbJRZNpafYPEmSJcBH/h73OPfxQr2SnqU6X5CfWCGuxXgHMs6b+
	uESeiIAlGpfPG4dMLI+KQz9pPa+97EWRVJWRfxwl3qq60=
X-Received: by 2002:a17:903:1845:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f58d10589fmr55330695ad.45.1797843370815;
        Mon, 21 Dec 2026 00:56:10 -0800 (PST)
X-Received: by 2002:a17:903:1845:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f58d10589fmr55330365ad.45.1797843370304;
        Mon, 21 Dec 2026 00:56:10 -0800 (PST)
Received: from [10.133.33.203] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm18558125ad.36.2026.12.21.00.56.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:56:09 -0800 (PST)
Message-ID: <b791b1f9-634b-4344-a910-bc4b86b05e57@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 16:56:05 +0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/9] crypto: qce: Configure Crypto6 before issuing data
 DMA
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-4-fba1486dbf2c@oss.qualcomm.com>
 <2c592ec8-d809-4cab-a604-15c0b9b877a5@oss.qualcomm.com>
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
In-Reply-To: <2c592ec8-d809-4cab-a604-15c0b9b877a5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28e9ab cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=XyCpHQS4vb-vp-5yXgEA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX4LpQOOp4QGkb
 lJhSEIUEDYAs09sYhf5v15BI5FM1ewOwSEZobaq1+BfVi6zsTa6lRTDpCTV6wT7e95OYv1keeXN
 CHs/F4Ltle/04fgbKK3mHpUeZuH88HEDRbVWGSC1IxR1lH9yrmHGy7oIqfcOo6+Lb41NofJMdRK
 /Jfe70qiguCyakYSOQVyEMATcUcAIC3c4/MDKSWggpkjeoTad24N0V7a/BSP+pJtKJQX6j24Ao+
 RobBU3ILq6nczMDxaT0pgmAgScw+XnXCkv6nFowXj8AWXiP44v73VMB50TzbUIH18iK/xAwFRAN
 OpvyOB9yySuWCIyH3BxDEvzdEQrw4StIVkOUbOvsL2pWvZkYxtSFe1xhB7vBjS5GIvLV3K/bA17
 cjacvJyaLV9yfKjyX7P+hxVj6Lv1todlSfjBO+BxP7mOo7VrWMwlWr94IoSnq71Gy/xh9x9WnPT
 Ov2Ci+REhRiN13XyYkw==
X-Proofpoint-ORIG-GUID: OaIQtZW-XMEHCMJGc1hTiwaDE4F3z4Sp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX6KQSVXd9Wv7X
 jM1B2NifArqp388pRUzbdODhePaD18+tLAlpQ0+8ETcsjW0iuMo6WF/kqKBu1dCCw5NEW/PGqde
 fmymOw5fjNoVbuEdyUjhDHNvG2Shz3U=
X-Proofpoint-GUID: OaIQtZW-XMEHCMJGc1hTiwaDE4F3z4Sp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024


On 12/15/2026 5:13 PM, Konrad Dybcio wrote:
> On 12/15/26 2:01 AM, Wenjia Zhang wrote:
>> Crypto6 requires initialized BAM pipes and programmed crypto registers
>> before data DMA is advertised. The existing request path advertises the
>> input and output descriptors before qce_start() programs the engine.
>> Changing only the data/configuration order still leaves the first pipe
>> initialization after the peripheral configuration.
> Does older hw tolerate this, i.e. can we make that the only code
> path?
>
> Konrad

|Thanks for raising this. The earlier QCS9100 tests used the existing 
Crypto5 ordering, so they do not establish that it tolerates the Crypto6 
sequence. The v4 candidate currently retains the version-specific 
ordering and has passed all eight automatic full QCE selftests on 
Kaanapali MTP (QCE 6.0.0). I am preparing a separate test image for 
QCS9100 (Crypto5) that uses the same startup sequence as Crypto6: enable 
the BAM pipe -> configure QCE -> issue the BAM data event I will run the 
full automatic QCE selftests with that sequence and report the results 
before proposing a unified startup path. The experiment will keep the 
tested Kaanapali behavior unchanged. Thanks, Wenjia|

