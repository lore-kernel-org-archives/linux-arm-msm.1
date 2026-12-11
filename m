Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001688;
	b=M7fMUWGxcdVZNruMQR18MEPUTFMP9oMiaWc1KHQrz8sq63H52QXlnYszb7Xft4dNEw5H
	 G0GLeIeex+n5Hgu5F7OT6iVrjrsKM0IqNkycV/BcIjibZyUzjkbY/ptrTJOOBYycWMLNQ
	 s0MAxJQ6HyO1EeZvRj0J4V5FlOaFoG78LKa9nhQmR9y/Wnmvo2i6lrDEc9Lj9BVEO/yP7
	 7572VRN4/zAh8TXmnJuc2/QpTCHafeeo+0l1cVfYT+oOIOHn8D5GU45YJk0bjpC/iO426
	 mLdoevhFs0bsCiBYKj+3aRXO0OXIHNKj/NeU+4giiDDRjY4LsEp2v6+YxrOlE5rr/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=44czQzisf/eeZeKzmILmkIQcDWd7LOPYVL9phen+qqg=;
	b=Lj5vex85O7Rq+eUU0Hb/Rh2OSAU/9x7lR84SS2FN8CTWDnhcXyaDw+UgreiP2sPZunBp
	 Ewy1mQPst9qY/besk62RjbZXoWBdvb47QHvkb2Rfd2WYwCV0cnn37EcILj1FqotBPbZ6f
	 JZCRmeK+8TfGAbU8uZFUxWV8+E8CWhCQBKtc1X3DY9GxWhrwTJcrJ/F7npyLsD//jgfSj
	 oLEnsCUEFPmzgYCv5bbJZR1jHmMpVClbJbBcGyo/HEPWMe8bU7dRGbNJxfTB9HVAKxCF1
	 LxaZrGv3YldZcSruWoqjvCJjfnCEAOvuAdXtb9mZOIw2zp4dT9AJ9/NYzB8yL/Nl/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1ZiQ6eb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0r2r9i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E16606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1ZiQ6eb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0r2r9i
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwIWn1724521
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:08:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	44czQzisf/eeZeKzmILmkIQcDWd7LOPYVL9phen+qqg=; b=K1ZiQ6ebRm3kHklO
	yOfIGWSs6GYKiP+VG/vje1Zg3YWntiYmHVGQONIuO3xqmgIIYxSmOmpNFfjziKgP
	FMHXI9HKNxj8ss89/DPeObWrr4Rf0LxOOBV6i5s23Rp7h5irPcxTE3aR2Errzcw7
	P8zS2peN2KCBEr2NkA/2HqUozpz4Oq4DiyhgcCn0imOwg5mF/8QcZJOnmoksgu7+
	/OqhXNMbYmmIMarfbNc2fQfDVWGodiSAre++0DQBjDUP8Vu+GEpNYHeLtGLABJNv
	tJjMbE2BpGz2vmM4Gwd9FmHwC6zoq63k/KUMXnp2Kney+GKOhLV7yGfrN1LTQtic
	vldIGQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpawt1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:08:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-77f133855b9so35222137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001686; x=1797606486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44czQzisf/eeZeKzmILmkIQcDWd7LOPYVL9phen+qqg=;
        b=Xm0r2r9ivjvM0vqPei+REb9P5gostkXJ93zl9qs9ceM6dB5nzGcvSN1yzZeejqUaoD
         uMFO1zF5Gqg0oocSDVqwSqhklBVh7MWqsUIfDlVUWdjP8wvsFfQZFoIckDiFEGFyr9JP
         qP/qd5ocUBX6MPFfTS2ozU1bndg+oQbvoz24luAUwkwr5lPx9OXRM0gpReNnFXt5cuyd
         ja+del2Wvme3DChNTtBoP3HCvWJ+n86nU39ljPeISkXkJiWkwfiFZyf3/g8MnZgr8YGP
         IAhjgSu9tW+IhvT5C7LHWse94ccZ4IIEiih4RIy5NmQgoKIM60Wv8fPIW0pkX0dhj/kM
         eADg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001686; x=1797606486;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44czQzisf/eeZeKzmILmkIQcDWd7LOPYVL9phen+qqg=;
        b=sk0hANEGLQKv+kkyRS3FjOn5JhR6R+MSWknsYUr9mxHdLFAkH0DY325bxVGCzwlNzG
         R6qrXvhnJa7eMunEkaEHYk/AdtJ0n9s2gX+P9IltSM8juy5VBmmejTRrYP36MHYekRTW
         x/9tSsOUcuBh/mfQqZRxEw1BnGXDUaR9SHoa8Jm3TStyFKKdEWfiAqCubWIHO6Z6ojuu
         fK2Lmd4HjRT0H4DeQRnt6/0cLufHsIjW9T7cDSeWPPNO93CG515clEHyfS+lXmGn87u4
         ML3G2XbnHZ3DBOv8BNS/bsEzDwqxJrTiZd935/Cl4p4K6BDZ047Kq9OsqbfoUNX2/GQu
         73ig==
X-Forwarded-Encrypted: i=1; AL+hErGcL860zow/FgcU7iKJ7eBznl2Q3Z1UAiQ5r8Q72E5Wk91lrsAY5I8B2O3aZ8/zrmB5janIxEM8bPa+6K0i@vger.kernel.org
X-Gm-Message-State: AB4q+uHMnPl5eYUZepGes+QqmYl8GcZ/MHrsCMKns9/42Pmt7AEMvUio
	HFB8fXTw3XdC99c4fGDVnCx+wr1+XNru8q3CkHsWCGRb6vDuavkC5tkkN3lCBuPOionVu6pR6B/
	tW+0f4n/N+ktO3WmoIH9Y624J4SmN2hqfXbiRvShGKk8tU/05eZDQFF5l7CuUnbXVIhtUXillNF
	3p
X-Gm-Gg: AZFdTZe5NDb+e/H7GO6eDPZXxQ1depJk5/1Hg8EQQK3U5Gq8tBYZRNYy+2H9GdvTDGH
	9wXinS+ZTyM841d86KrM+DnlZexdyvpD6SsX2vvYdYI6c8ZB2i06CByz/gMRN2LsNvUBfXeMiyH
	lppyLz3F2VNn668f9X+nRnm7mA90Z03tFzFa5IDvgqG267t2opN+M3JaM9JBk9rodmTzyrtssHX
	DTnemiF0EEVY6JxjlLYqx8KOkQjYEDhNnYg4f3bbk0s/ScovCJgIhb2KLoIItyfQxamB4aShwq0
	vRc4s5/tCgNcPJULB7L48bYftcfqdvGRj1pJ9DnCIhizy/QsK71cYqzPM5GyIRAImsFfLXw5joI
	kEx8CXoMBqLS/vdM+fLy3xiDZWeG1BbtFbtEEqyoINS21KO7Z8S8GA/cjWzMgOMoXmc7VPYg=
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1623108137.1.1797001685895;
        Fri, 11 Dec 2026 07:08:05 -0800 (PST)
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1623051137.1.1797001685356;
        Fri, 11 Dec 2026 07:08:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c25c05712bsm313910a12.12.2026.12.11.07.08.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:08:04 -0800 (PST)
Message-ID: <4c95e031-318b-4a57-ba63-900ef459950f@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:08:02 +0100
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
Subject: Re: [PATCH v2] firmware: qcom: scm: Keep VMIDs >= 32 in
 qcom_scm_assign_mem()
To: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Kalle Valo <kvalo@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
 <20261211145753.4046323-1-ramonjesusmiranda@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211145753.4046323-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX5qzOKJuq6Oez
 oQKDrS7L35L5POWKvbFg2qgvkbMfs53+fpHKmmmnLgC4B9RXgz7YprTGC4MQiTuO0J6LyTmOiCT
 JWQBgTc+pRF8eyUMrKta9DU7PTHCcK4=
X-Proofpoint-GUID: orPYNf-dXFVLyNrUKHkTKhPgPA21OXiG
X-Proofpoint-ORIG-GUID: orPYNf-dXFVLyNrUKHkTKhPgPA21OXiG
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c11d7 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-YlXB6fcnODxFENd4mQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXxecJKnYrgs49
 wYtB+z4XhEUGrV0llbhJP+91Q1itSTQxatFB3/FlzwJ/CRhNt3RPfvrGuyQuR2K4KQNFOcYVlzP
 46eXMW3kBgd9pil44TUzbtVMLLUK181eZ3T83bpKKaiOwLpQuSipTkwB/JXXCtQqm8hdPq15NQh
 0196Td/pi+q1WXxRiNDAFBYS21rdIw4/62GWxEfK6b/4aVhH0wqDFO3/N7cubCUlIfcZ/nFhG50
 zcffsjmyQ9finR57Fs8mMPguqimewAssYV8t+8RheY9+bJCY/NmL279zS7ujcHbO7Z3pztJRsaX
 6+aQ4mXEK1sYFz9/3LQDdOoCttiaGoV1NzDCEGIBw32hCcaybPHVlCrROen8QedK+qIi5eNeFAS
 Y7mKaHIjUVk4+eGThhpeF6BQG+2wmybphfY3h2OfjDJKqcgzOKXMoPaW8c5M7IOhUg75nDtZFSQ
 SLcBTsZNmrAxZ+rLx/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On 12/11/26 3:57 PM, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> qcom_scm_assign_mem() collects the new owners in an int, so a destination
> VMID of 32 or more is lost from the bitmap returned through *srcvm. The
> next call then passes the wrong source VMs and the memory cannot be
> assigned back.
> 
> Seen on a Surface Pro 11 (X1E80100): assigning a region to VMID 0x39
> returned *srcvm == 0.
> 
> Make next_vm a u64 and use BIT_ULL() for both bitmaps.
> 
> Found and fixed with the help of an AI coding assistant (Claude).
> 
> Fixes: 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm bitmap")
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> ---

Thanks!

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
