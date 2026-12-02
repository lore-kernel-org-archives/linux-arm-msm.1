Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213739;
	b=fmX9vMeue2WM6eriZ7LGrz6Iyws3WKkV3eyElz8rD2zc8XjN5oPCgJkpkGz9AfhKf46f
	 9PvrGAcyg+dINTmYEDgoJucDO8PJaiVhAHrxX3WxDUt6POAMVVprgQoANdGY9qEy0vpCk
	 aqa/sxhYVjiFXK8ZQ+zvrmltUlPNUfnbrMOyLYNFFBppkVkhD0d8tx6peexqc7QgGd0tJ
	 F+F5H6R4tDR1w/N4WM8zv/LJhGT7XDKeEw52IVyKybzvbWubeMilSxul+WKgDBSDUEcMR
	 XWCIx9/AzyfkLA3XKoFFRj/h0syvd2NdIf6ukOG/iOxG7REwW3udeF7BMeV6jlFuGzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QL8iDlc3GnK9guL1bEz7ozizXPzwxmqeyabn13uG6Pw=;
	b=3eZ/pEMDA4iUfPAmS2KPh0nor0V+f30YnU6HG3cTE75uvBH/1UqVgDZBh3/h7Krd8xV4
	 fz5DcJflE+QXPA2ozyw7O2VXOynQq/Srza0v+BxxnWJADmmHJaKkduN50JGJazkqHQWws
	 sYqfeIH3+OJRh72+fImipfd7vKNpNW2kRDwtB3aXaFZahEKVr3PSnkQtSwykBvkUD5XDb
	 2J8eviaOofYVxj00xWInR+KN02rOtX0K3FlveFlc9R2Pi6MdZWpH8GfHLK7BF+b0Xl175
	 zgk6ckxKFwJXxZ8mgF9OIx/adbeOPpK6L/g9bmW9St4aWO5zRRBJ8p6hl/CC4ZV+iLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AT0m3XKQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHS3vUNY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE685606A680
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE685606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AT0m3XKQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GHS3vUNY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BlmWA018893
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QL8iDlc3GnK9guL1bEz7ozizXPzwxmqeyabn13uG6Pw=; b=AT0m3XKQF6ke109R
	xK7YmIWFkC3d6NhZ1bbVP3vIAWKfY8VdzrIdqgMVgORXAO1+FM5ONcBwHAuOsR2a
	mowx2He1xn0bihOKCp0173X1dVKsYGGAipyXYaMnEOT3ssolgOOi4DgWEq5Oy0Xw
	DOuL3RAexrOzuI+5sU+qI6URHRQhqxkU/YqUdY/pFYIdJK310JHnKyVSslAkS1vQ
	7MKSAKLknLX5+kbTNvlzUItF8W3N+R1PBqP+RTxpXb6SgjGtrV0ydcWECy2E3OQB
	jW0iPBW0x0v0ANu7syqcL55UqJuClUjDWWyIcOxUXkdphhGcnhRdhEwqhRGeh7QQ
	2LbqjA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0bex4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a0688a43d3so9738797b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213737; x=1796818537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QL8iDlc3GnK9guL1bEz7ozizXPzwxmqeyabn13uG6Pw=;
        b=GHS3vUNYHohernrR6jOUED49uLvJ9khpJUUClyiSkw4EbCXxLhW3hDVCHLJ2gtiV8B
         3rflvEe4XGxzGW2vItNKaK04ImGgxj1lR+FkBxYyTmBLuCBFD01a/9Cgh38ZOrRGYii7
         TmfLL7dZ8yP2BxBrzyoCLeVTsYTV35uS3/ek2urn9iBAjhMtMCIfKfV+JzkY28gaWCYw
         gqUed0Tw/gKOeoasZmNuVfa/lDyVMuZ2g7+0fbnmgG5ksezue+tAZS6Dd0yrZwIFmoLW
         eMRFZ4cBJAejipYEn/gTWIc0A5bh5693YuyKULRmUvLcfKEQ94fjDcWlFre1rkeztoSX
         7SDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213737; x=1796818537;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QL8iDlc3GnK9guL1bEz7ozizXPzwxmqeyabn13uG6Pw=;
        b=b5ZoJso5RlgrihD86cZZAtX3okOVpVk1PG8KX7e4cwc5h6XDj3mTxIbXpJCk7885P8
         NDTNOW6Zc8xoZVNX87CamEJJY/cbaH/WH4qJS8KRtHFWrJfizZi6JI4jbGqbd5pLlX9Z
         hrynfVqDylkESXHvLjvpVglFdU/38ukvIAhl+HsB6XgDr5gKbbK5bQA5394nIkwRUXJj
         5hfQ8MeV+fz+dn64WkH9YpUlpiuFMg1eKNO3roN62RoG/WGVMkgwfcS8w2/4wm1ypJOu
         QB10lbdhfVMDmCy9aMdJoyoPvZbww7eJ3Tuwd3xGf+c56odNhjPlOnRid4rVGe5VpRDw
         ElYA==
X-Forwarded-Encrypted: i=1; AL+hErGZ6levRQ1/goDKIQzvCfePmylY6IoCzhVXI6NUIrAP5i9ezseQ8DznG7fTEYYbQ/lwSZ/jPooqIU33bALA@vger.kernel.org
X-Gm-Message-State: APuU4Z+z49AeEjCfwF23ZV2zsGuE0Mq/U5IrXXiANlmbTc/Rqcdk9GhO
	UKbgXT0XinPSWIqF582f46fJ5J+o9K3PR8KEfRj5Z7VTXVKZhu2b/af3k12r5foZ0cJgHrUgdfx
	WbuJOjBbv+X7pLSjG9jZP9IexsW0i0brGvYRUIXUko4/9vIWcsqDSHXJOJDfSQ2cOY0Cnq5ypRp
	gO
X-Gm-Gg: AZFdTZc8miJpK+uTIEeDbVRPxfRyT0Bw6yo5h8dDCQrxFnZsq4OcBLVXlYzOZ9HMr+f
	bjzMKORqpLXAw3HFb+o5Ai04U5W5AkAgp9IsXSQUC8Um6gzIFiSKbXkfg54yqxu2z7YgKzAHaVz
	TyXMnFTDijHZ7LPM1VD6Ao/ZO+YkISBcjqyPKSIEmED5k8T0si3Xb0TM0QY9rN48wVB696fm6Zx
	0gStOgeevozm6v2DhUnyvEV/Dh9/hjgFiNp4p/ldHM6rMoUGVgRTxMTdQl3xe+qz11s7SrIocyO
	q7Xbuz1pK7yYm+5pMoDCrmRK5y25SVLSQ+FIEWiHNKdT5GqjEetgbVZ+glCHa2keLKsV7nanA7o
	aExVQunxJa0olngN2i3OOa5A6n+kuH1QUCVvTc2eclKGD5I2P1uOJEesJcCCmgwNPPRUkQT/xIB
	tudbo=
X-Received: by 2002:a05:6a00:4197:b0:8b5:bd06:7aa with SMTP id d2e1a72fcca58-8c8794b8772mr34129189b3a.6.1796213736899;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
X-Received: by 2002:a05:6a00:4197:b0:8b5:bd06:7aa with SMTP id d2e1a72fcca58-8c8794b8772mr34129149b3a.6.1796213736417;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87353b889sm22163544b3a.42.2026.12.02.04.15.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
Message-ID: <761293e1-6227-44aa-9ad4-001ac758036e@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:45:32 +0530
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
Subject: Re: [PATCH RFC 2/2] firmware: qcom: Add legacy QSEE secure log
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-2-9eaf98f14605@oss.qualcomm.com>
 <363658ad-1777-47a1-8e0e-7323ecb0c4b0@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <363658ad-1777-47a1-8e0e-7323ecb0c4b0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX8I5HNlajo8oq
 Mp6W6VOp70qfCByMsw200Wkv5uVotwjshCwfYH3fa7ZbP+qI69YZOLyUuGmCyECQciyXeTNSepi
 5M4N8C5G0OuLrlewyqS+W1hIjiA1NWhjuRqIRt4pZ/65SazdXXgfp0vNwld6LX3xKc2V30U2YcJ
 Ch9Yqf1Hp2ycuZhzl52ylXVh1GWBemE7pK6Ok1lxPyF/Bp8WqTSF/o7IZnQNNW9ld+asiSDbG/h
 jFXOlLxQZhFTQsg0K99vgklGBASPqpEZ2FzpIretwjTnYFdrGwOSQ0rrxzu6BTfrxfDMmxnqQnT
 s873i6GgV7otC5YKJcAH7k6WIrjUC2/AQe7581EauqeI1ppW1y94Fsr13Hg6csU/5FZ5Jyh7X8R
 qoKATckA7m/DeQc7bnCkpkkQ2W60cSfzGfZmTeEuxlodCtpCf5G9mFAfD4Ovvm4U/b7gTNPY5So
 0e8O9Il+bfnaGFMAAsw==
X-Proofpoint-GUID: e2w-nK8YOUyL_3S-XQwPPk9x1LNOhZiV
X-Proofpoint-ORIG-GUID: e2w-nK8YOUyL_3S-XQwPPk9x1LNOhZiV
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b100bea cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=oqqo9Rs2QVqsX3rVpCoA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXzvrd0RloMRJ0
 bid29sSV+oemPkXMSxYdPTFlkTdD8wDC/T80wlcqFjyHlQkhjdSwC8uNZyiXPSZ/g85ftrNDuKP
 cgoECatymOTt5t16PP485DP/MeX7Eek=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 02-12-2026 14:42, Konrad Dybcio wrote:
> On 12/1/26 11:33 PM, Kuldeep Singh wrote:
>> QSee log(or TA log buffer) is owned by kernel and QTEE doesn't own of
>> it's own. Implement new scm call to register this buffer with QTEE where
>> QTEE maps buffer as RW and RO for kernel by imposing access restriction.
>>
>> The qsee log read mechanism is somewhat similar to reading TZ diag logs
>> and be done in userspace.
>>
>> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> -static int qcom_secure_log_mmap(struct file *file, struct vm_area_struct *vma)
>> -{
>> -	struct qcom_secure_log *log = container_of(file->private_data,
>> -						  struct qcom_secure_log,
>> -						  miscdev);
> 
> Please massage patch 1 to more closely reflect the final state of
> this file (renames, placement etc.) so that this diff ends up being
> smaller

My bad! It's renaming functions and adding more diff.
I'll reduce the churn in next rev.

-- 
Regards
Kuldeep

