Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091059;
	b=XwgUM3v6blzd8x9j0qRz/auytdzFkRUAcIl4YBbd6JzdrZgWn2m6/4DidXXRnd0E6su4
	 1ykrg+wkRu/ZNQK/yyXppEH0aXZV9Fcp0i4hV2hOFK0jlUmbnzb2E6YvT/epqmQ8InYjJ
	 R4Kx+YsQuVVTuORrrN/yLBsWFortahede3BOKag5Sge1z93NrxhFFjF+pzepzxs78kFnX
	 Tnc6YVmm9P/7BlSrSs6SaiV1vair9Ga2cuUjNo12LAtxgt8AQm3J2zFC4I8dgzGMVPhob
	 OR9JcBtu0xj4nHjEtNMPd8FpSvT+QQLS2pwdzquSTJFloPiOdciZxl3NpEJPHQY6blw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
	b=X+bSuitM9oeVIoAJwiCrPedeIENW6TWImCiL72q2durINd/bNKB+XqqR41ypAGKqQZkz
	 D9nB1bOShZUVWRd42cYKv8KrVG/lELXu72X5cxfSm1Rkk0XPG4WJ3g4PTDOltMSLu2BZn
	 UWdRvXqMg5KxIf7L3jD4cRwOdr5W4sTTiRO7yJTv34YsLAgwjAt234QC7wTb60Msy/rfE
	 7oInOq/JksOLDiqD0RFrwiJDBOL7Kg0YIY2/73ZVjf3hD8g1NkTqZeWrK8P8XRy+Zka9g
	 lHwfhaV+Jp4Avy/CPslKd/PgQvZHfa5RGuTVozHOXW00S9Frq38mCe0pBbuDNzQZA/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=evA85rCt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZoDPIEkT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1A7606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 02:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=evA85rCt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZoDPIEkT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Wiu13987068
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 02:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=; b=evA85rCt7A787y+F
	VpORousXhm2qhDpKkfXvhtVreCskoYc7PZT17P3TgRpS/wlQl2EelH9DLw0sqdbL
	Q17m98fTqXICMKyeUT6Ie8YaAivZ0WLH611TVUIBPzNO5bEdX4XYmKypyblT+4F2
	0Bu0muzdd4Jr6uSNT5j8Iefddj+wQTr8wOafqL93BiICGumQtkdJcE5SEGY2cFMs
	vTG1vEqeaOTxzdHLRWpU241RciXTq/I2XRdjRTNua0QGM6SOyvSQlZHRrL1O7Daq
	7Sl3SExiqnD1df+N/MGx2fYtgFPbg7+ckShFaMZShCTGER+ToNaxbMXYGFP66Z+U
	wKHOMA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgs6b4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:10:58 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5bbce6a34so364455c88.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796091057; x=1796695857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
        b=ZoDPIEkTFBqJ4rbeAZv4lf0MN5lr59ha+HgWxTwVWDa8pxF3GmcUYKzniCxtx6bWPl
         Zyxn0eXWfeeFKytXr0FrUpkBqrYc8ACaXAG2rqhgj9yUdYJnWxcLB3zzQQ49eB9pLPm5
         9Nfl7dcuTRIZZ476AfnOFaORuBwMl22EjX80Pu3QcieV7BBQH9Y+Fgi+TRGadEgZaGnW
         TXlONxaz/p/Zb7YwcwUu4MXO2M2A7YCTOGQ3RYfGp6y9mcGUELQ/2ALaLACdGJWZsZDi
         KaooJjb5I8I/NR/XWycwD2zwHBHIx8Yim91r+2uMO/3XwxwjbXt4wMm5Oar+EFBW24jE
         ccWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091057; x=1796695857;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
        b=jb+dXUBeDzNQTZZda2DHohDk09/2mmlQ28mOglxFho1fCJ0X4PanMXRnSfNtrJfQaZ
         64gktSQaNlYrz7zzJ3NAOex9M5KUfEybBzN2Jfqc5fSvo2Pb4TVv0pzA1Pv5FeYgHw/J
         uIcbzZ6rf+X9+2RAhEa5uZsd27BicG5KYw1GR2KjL/YCFIyKaS9AnhSYixqUeQDBr3+I
         b5hGUdXTQSDnwKrW1xQhlrbn88WMgWMbgaXBpy0fWA6BHtt3r+hVqwm2q2t0DDPn6cXp
         ND3/nFmzu+XKY16yf1XJJJKuBgKO9cNXuyEKSSDDQef43PAY9dbiRL/bi86ftUUDljZp
         j+kQ==
X-Forwarded-Encrypted: i=1; AL+hErG6HwXToKuVCZZGJX0Td/X6bNhh+ivhXekxlLwveq6itxvP4JkcUJTWfcfoVrJpIKXxfDwQLj9TuRZoBQtz@vger.kernel.org
X-Gm-Message-State: APuU4Z85cH/O3Y+SDxqtgQozijHUt20XKO+4QuG65Zy/0u/WHZbUXnjI
	QhOBPXJLgtDq3/PYeJOZKftwT5UNkE/XDjU8KS+JzYNUOcTaDFA2IltQJIl/nJYbyzviMaRz+Bx
	p3FYlLhJCN4a2+KPWJ/jCBW80d04VC4iwPOSQWP0hS6NQNeVbvytYwHa9Ashov31yMUU5
X-Gm-Gg: AZFdTZdSLlgY4GVgYTam4yyO4rn9Fzy9wyPa98+QZOZnMErDchR/erYfB5KV2lTHeQh
	bOKACVcAWUV8VtA9ehj6MwqcjPcB6ZUnY3bb/qCOYMapVTmI5WJyIS/z5YsYtEFZKnfX3wchLeQ
	eCbky7mBnaAg0QNcMtQAa4YybP3m6Z5KRR3vr5LEuLyX+sWkiKFCoVzVTR7PIG/f9A2pcgo7XkU
	RCx29OU0KsnSPDxWYyB0mRxwVjUV4uHtqGFRNrWlJpYYDweNIAyxEjW/fElwfCiJRCWlgzJPWyI
	uyP9B4u6cSrW8FPKWH5UtY6zn+4hcOZfU4rihdPIRDd/ZZNmeXtyIU2ynQtDyaZQQNAKBgLj21f
	GeXL2VrhVYkpoYJCvRuEkYQ0z8ri01oBMBoxDFPcpm/oKJfFR9CNXWm04wXhC/XsqC2PT8ZeBBO
	ZJSSTUrXPGbTcmvysq3RvzN7E=
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b56f87ae7cmr26575277c88.16.1796091057253;
        Mon, 30 Nov 2026 18:10:57 -0800 (PST)
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b56f87ae7cmr26575253c88.16.1796091056720;
        Mon, 30 Nov 2026 18:10:56 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm78813762c88.15.2026.11.30.18.10.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:10:56 -0800 (PST)
Message-ID: <3c308428-58e9-46a0-9cc5-6d99870accbb@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:10:55 -0700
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
Subject: Re: [PATCH] accel/qaic: hold the dma_resv lock when mapping imported
 buffers
To: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>,
        carl.vanderlip@oss.qualcomm.com
Cc: ogabbay@kernel.org, sumit.semwal@linaro.org, christian.koenig@amd.com,
        phasta@kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
        linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <1795076088845-1-b103cfa7@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <1795076088845-1-b103cfa7@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX4PYDt4hdK1Pd
 T+8tK5/RE2pVU/r+kz+N1JMwtI8eF1InDS67vXlqnpgmlxZ+dBF8c/6bfkBCQvyxfmPbLWecyM9
 kyWNlEJU2p/eVzJmskMu1TOdWZ1KIBBSW9N/nQ8QzWvHbhLgV43wJ3Zex50qTA9vvhpbD7WPE+X
 iEpMeDqAjBU/8psdUma6eNHx8vlYkz+Jzj/msc9HNix9wNru3mxJI3wNlCEDtHFDhpS0vg+VwFU
 TmB2PikL5dKwu8kdyKIGLUcrQhkWQh3iUixhtrUzbfHtqoLVR4dNSFeAcW63Aq3qfOD5zFOymIv
 +7QRjedIvjzomTSZ74+mb79HyFhjDO3Ryp8NHxENiuYT72jIZ9Tq45elXB5m88MiM4RvgXOXVB+
 YbkHSQN1lGZCV2Z3fVS6IQZoAZfJmWFAdbrr0zuCK6UUETO6zWE+V94BiEMpT3FSqkA8hbHDoIs
 ZQ5uVy4MP2ZgO2CsW+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX9NdCHzD7XDqi
 iMovEapXD0XcX1q4ODqRPjV10z6/K94shp8S0ENBKw5N0Atr7alMIyL7agcoOC3+ee9Ibk9qcPS
 r6Zur0Ozpl6Ax+0BGqI9f01FjB4S2UE=
X-Proofpoint-GUID: ZxEPOesp9mlRGjN5lO0cS7NNXi2fRGWl
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e2cb2 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=UuN_9RbnIQ-5dlSAKtMA:9 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: ZxEPOesp9mlRGjN5lO0cS7NNXi2fRGWl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008

On 11/19/2026 1:14 AM, Wang Haoran wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).  The
> reservation lock also serializes the importer against the exporter
> moving or invalidating the buffer's backing storage for a dynamic
> attachment, so an unlocked map can race that move and use a stale
> sg_table.
> 
> Hold the reservation lock around the map and unmap calls, which is
> equivalent to the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers.
Why not use the unlocked() helpers in this instance?  Your proposal 
grabs the lock to call the function, and then immediately unlocks it. 
Seems like less effort to just use the helpers that you point out are 
equivalent to what you are doing.

-Jeff
