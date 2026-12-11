Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009098;
	b=pLFJVqO9nwP8ZaDn666ZF1gdHqqo1k5r1oxgNJ8lV62n3UzS+pQkHeOkBhP3l1GjAKv3
	 DFNBozNq86EEZPjUbDULJD+3AIsU7rmBJfflyzWlA1f0FxGa3RXkEJ9zs30vh5C+2xaJc
	 qS4H+XmO0XJHwLOPU+RS2zpLI5Yigs1uTupxnZnaRHo9YdsndCNfIbZ9UVsaqVcX/kSwu
	 3tjcrS2R5X7NqORpkYSAoavyUvSX0tIchWNClIpIHx9BwP2PlmnYGrEXsMV9t8+TQMiOi
	 rn9dzuXHLKbJLGBch1jcPm7rjLuROSudAxzo0HGBDTIexI0DLw785n+e6yDqI4tpoQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=;
	b=LbGCYk7gm0x3nQkuh/HzcP9vw28PvK0Yab7hJuASfeSb+Y6bXNre/W02m0Cq593rdF6p
	 nbucIiHiL9UoJHJIBpFJ0gH6HJCIpkCGYdGwWWc2Jj6ARO5I5iZLDdhPSdzEKerTkTpaC
	 ttOzA3BGCT2usbvnHfSGWe3RIlzi3avFmth2IrrGqBPrS6YdqTONEQjzIrpy35cK/mXn4
	 2R7RQPpDoh6eBSpTQZCS/h5P7/NXIK3T4gCYBWQ9LNxmrjT86MKl4FsBDhxeqMJb5pFl0
	 sVGidH7stJKz3NwvFo7QZ5GT1fI+gydisEPcI5kngRK6QcWUtjupSIU3TbaTaYESp+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G7f/OxZQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQtkAmcc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52901606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52901606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G7f/OxZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQtkAmcc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuc8O3109899
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:11:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=; b=G7f/OxZQRlcN6voI
	Dle2momRdeJzhumMtSvNrMIvEcO6PdadXTFp2Hffq1uIVrqNbNjAe6ntpP5NVS/r
	2y2saCZCKJqTjo13o4bLhovl2wM2hFHqE0mDkTg1KFndOidipJ673M68zmmNGKHX
	dCRy4qCqopjwU70MDzcrdChBMTQX/dWm7ZNMRvkmaH0md4uTg4FsMj+9zFaVfz+w
	gkFqNu7mzo4+mxJJaknpEvFlwYXVLN0H2uMa+pH+6eUJ1xYcMRxIIimAyrkI92gR
	r+UGlIE+Cpyk5w8kQNUnc4NljOTte2qT774TByV2Qf6n4MkCik6zEWZb5RXAOcyw
	4yFXwQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1vdmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:11:37 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386df943355so555874eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797009097; x=1797613897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=;
        b=EQtkAmccIX7A6uh3/2Vzb8GwDlXr1aleKc9bzggnI6y+x4vWR5M2PllXKk+HHA0P+i
         KlG/nLXNVd5A2zl1bTWa6fsLgFB5Ti8QCerIAeRrPbCsR22Ulp0TyQmyWoBmHYKp5IE4
         XH+3klVlVM6BhLyVDsMDktXh/SkEPqPiTnTKCobWritV1mYTpjNZ1A0Zd8+pJL4gt+5x
         vqefpgiXmqAXf7U6dZ2WgShMyVnWk8cyfnsnUBUF0Gpnp2f1EV7/dU64WWH0SfK1E+6O
         Lbwzv5JJGSOuJWbJ9Tde5Uu+etO0TKFnS8CzTk8047opaJYy+adftahfN+NZYtBGQmg1
         XhdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009097; x=1797613897;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=;
        b=YNkiOm0Fwqc/Iz41A0XmSp/EyRgldqLbAuq3pCazyymxjYBmLTXKFnhNXcpiJSneSp
         vmy+1nACygua2VNyngY/LDHKGFGJ1hRgZNFDIQLx3RXbPKOAVpNoz16xFi50dBId5jdB
         mKJjKnyoGV436Wmj6kRjex1+tl1YFPWC4snqabopkVtNwDLkLDNSXYkfISZq3HFWDhWs
         3LC9ZNOWpwlFNFCGPT8+P08esps/X6v1aD4zeXbSDaGenmtjPBniYWMrxnCUPVtOJUaX
         Dm4DP8X3Hu2HRFLLoapM8bpbt1MepbbPiW1x0Iy1Y9/8RHzEovjbruPTXi3w8CEOxsfA
         Zj3A==
X-Gm-Message-State: APuU4Z/lYzB4JBTpZD1LJWUyEISQzEdoJBClGKOGrCXKW+FFX0UtPGDQ
	ZA7Mae6fKC6k2R91ceaITosCLefnvb54mD+IlI5q5b/5SqmVmP2Z8IlhxS316rKFlmonF0Rvksk
	4WC3LKynFZLhTkmRQPlQeXyW2U3oZIcQkmmgUc2moMKo25PaDgznh/60a4MWGY65B7TBr
X-Gm-Gg: AZFdTZcle2b9cKmPeo7HIm3s3tkgQktAx6h5LaT0Qm3xXrHrulgTHw3G5cOgLYBQNEm
	5QuEncn+1Tctx2hkSrb5XTFaJM2C2aOu04TN/ls2LsEZ410+zd01KzpHMzt/bUjqWB6W4rxpfYA
	GPPamlw2OcusSFNo8BTzTp6Ghy4nh2CbhDZJkhvN2PYfwo/DOZhLBg+sNemymYWEkQzRto0L2CF
	v7IOtzzseXO/pSSEcQ2wHS7Noz1Gsa4AJXyYAMNYDVP3Au2C6m6UWq27IjpC/OcaQ9Ccbh6XIjq
	mj6gTWFRlYunQkRwmjizCpBA2H+B7adq8cshRqmlh3h06w9WhoPKBQL0PTb2tFChrxGkZzuhM9h
	Jn41yHPd9V5HSmUY5oZsdNrePgA/9OisWvTkOdLY1qgc4dKgkELn0ws3IduHooNXpd73RZzd3dz
	Lsa4B27lMIM/p40TvhVuNUErk=
X-Received: by 2002:a05:701b:21d3:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b618ecd649mr1554449c88.20.1797009096550;
        Fri, 11 Dec 2026 09:11:36 -0800 (PST)
X-Received: by 2002:a05:701b:21d3:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b618ecd649mr1554428c88.20.1797009095879;
        Fri, 11 Dec 2026 09:11:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm7740686c88.1.2026.12.11.09.11.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:11:35 -0800 (PST)
Message-ID: <0c0d7ad6-4c3c-4948-a62e-256de578490e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:11:33 -0700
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
Subject: Re: [PATCH] accel/qaic: Hold bo->lock when checking bo->sliced and
 bo->dbc in qaic_wait_bo_ioctl()
To: Bilal Hashim <AeeSec@126.com>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
        Oded Gabbay <ogabbay@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261129065740.864-1-AeeSec@126.com>
 <20261129065740.864-2-AeeSec@126.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261129065740.864-2-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX95E5D/x2SWfa
 lDxTlv2hyQptzKQlIgP0v4+ZxsKtcT1FLBps0x8WbYRfUPPzuMJyHr7bK7Nsxiol1YnvHVc1iMR
 SgJtAinldsxwwuhdG68qxlLyz4caS6YKn4JfkaHf0MfUuXVmEmKJZUunuqSrMajp+xbrn7ikz9I
 e0AfDD9UPYg1Jp0Jl8+/ppOPyibyoQbvybpt9WKBMjSgRQZXWyKVvvh8GkxhvqD9ciIBoZ6Zlmc
 iiSFH7CpLoqs2ztRNhjVEhKqsOWR2w5rrkuWpK7YV+HD4eLe0hkNsEo2J8XvSQVQ7gP6ibRUBYM
 xgUpXru9v3ZtrAALzkFGGFtLSBAj4oJkt/Ysiym7ILJnj3hvC2G967UwHDoDlAwMdQsGx5pwYkz
 SmyD1vaFkJhL4jidHtkFzry0AOX55LqxR7nawmu8N5IR2Df2D5DfCebc+5qY/seuE0JbKV7AHDx
 BZO89QiDNtrcnjpdPHw==
X-Proofpoint-GUID: Byu0QAX9vPLTe6Tmh9GmL6cVc76m2Hmj
X-Proofpoint-ORIG-GUID: Byu0QAX9vPLTe6Tmh9GmL6cVc76m2Hmj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfXynvKLZLgZjjX
 RgGJ8jcjzwQR2htVkex9wJknGH7wNDy09ou0Xyxfx3njf3hDE4gIEg7qCjqQl9N3unbcQeilZcf
 U0RVqK6Cyk+GzR0twFA9LHz9qRw8moA=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c2ec9 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gnbuhwpKAAAA:8 a=aY__0ttBSFHCryHMLf8A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110068

On 11/28/2026 11:57 PM, Bilal Hashim wrote:
> In `qaic_wait_bo_ioctl()`, `bo->sliced` and `bo->dbc->id` are read
> without holding `bo->lock`.
> 
> Concurrently, `qaic_detach_slice_bo_ioctl()` calls `detach_slice_bo()`,
> which invokes `qaic_unprepare_bo()` (setting `bo->dbc = NULL`) before
> `qaic_init_bo(bo, true)` clears `bo->sliced = false`. A thread in
> `qaic_wait_bo_ioctl()` can observe `bo->sliced == true` and then
> dereference `bo->dbc->id` after `bo->dbc` has been cleared to `NULL`,
> triggering a NULL pointer dereference.
> 
> Look up the GEM object and validate `bo->sliced` and `bo->dbc->id` under
> `bo->lock` before acquiring `dbc->ch_lock` (preserving lock ordering
> with `qaic_attach_slice_bo_ioctl()` and `qaic_detach_slice_bo_ioctl()`),
> then release `bo->lock` before sleeping in
> `wait_for_completion_interruptible_timeout()`.
> 
> Found by manual code inspection.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
I'm puzzled by moving the code around, which I guess is related to your 
comment about lock ordering.  However looking at the locks, that does 
not seem to be a concern here.  I feel like some explanation is missing.

-Jeff
