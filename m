Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851608;
	b=EgM0z1RzSk5T2lBuxS6F6CIm0eo/uGge4fOJDjKGMmZjNH3kRADpqXVRFIpvSSgPHki1
	 TNcnaencNK+AuCb3TnZ3Cj1eRHernnT5G/f7h7gOGjnBplKQv+zpr6DB7QtPpKlWL5qas
	 QWHi35yZCWNZ8wP5iI6JlZnTafb+kA/p2/KBrRdPyMpTZkU1kQ/NLOG8bOHVyNffMb/1X
	 5xT6TkZSMVsDk9sbplR2/ZfiARHqwattbmjUM83kEtmxyNXvO/Yozk8SX6dQVipO857cE
	 IMXB3+Ofpl1PNteDIXbiTvxGm54DdRLURRyGz5+Oj2Za2mylalIzz/CtY+CFrritXtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3lLU2uv0wVz7bZU4prlyvGwRRyNzyJoFP93N17YLDqc=;
	b=w3G5phuxm0V7VosGDyHgcB63lzuHZfJpMe+eTBGUgYBCrau/XMRCNoAqPDku9Bx1/s6w
	 n7InmyvA32Bd6oblqEFHBPg6sMpddv5yeMndQ3KHYOIBPWwC7B57pGzufHnDNZXfLHj4x
	 WGckjtr/z1Wkeu3PSVCSlPqONcrk/2xDOzzCoJExoy3g1rFU40Wm4ym4aOaiC1VKcsH/o
	 DKgvYyXcYBeZTi21x5y2UDK7QkPAM1o2VYkrl7nCIH5knJNkgPa809W5Rljwx+K522+rP
	 k9C88514c78eLs7HqD59LO4Sq76p1IvUXqujTnff4Dkn4Jlh0E0NTGplxSnOvGOxFOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ffgVwHxb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GYBv3Jue;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B89606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ffgVwHxb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GYBv3Jue
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLB4WpH3404652
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:13:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3lLU2uv0wVz7bZU4prlyvGwRRyNzyJoFP93N17YLDqc=; b=ffgVwHxbW30FnANU
	NW6gKHRDBOTJU8y7v31rzDIJ0poLGFyJy7m+tPG5ruFeezb/aGzrJqKDzY35qF0y
	RJxa28d7AcQBXF/0Frwradz7Ti0dvW0wm2/IekflVuV6jywC4hIHBciUbT9daBTt
	qziZZZDrSFwDKoH4MOsLWg88B0d4UUFtlq/8k8CKkUDCVHopOoJ4zeTiSJqVG7OZ
	1jcqzvVbrjlWHgbRHkXV1jLjnknrOkQSl1yHcjLpHYQEMMKC5UOj+vnDDfayuISH
	IsyeeuF6NglpucAOMldTbKI5+eiYc3Ta5RVgxfZ6lsVZbt4nq5iqOmWsvJuMd/JG
	LyUYqw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg0wn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:13:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5606ff1e0dcso3890111cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851606; x=1798456406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lLU2uv0wVz7bZU4prlyvGwRRyNzyJoFP93N17YLDqc=;
        b=GYBv3JueeN4QSxb8lyhPJRFbHDWNdG7838rf5LJmejeiJCJnhge2OsOVa9a+AL1ztY
         6MCufnr7NKqLC+jRY+5CehPekBh0F2PMVM1pU5gbq7pmaiXS8DsJgEWe3Xf2mc6l5uUz
         Fj5dwcqUIS6MK8+sQkcuHNQzXNTKT9MgGj5LIB9QXapgtCdGedWkBF7opb/cbpnsOcx9
         6Ka2w5l8FQGJ9wL8fb4aI1GKOFRKzR5BCPTg6/O7bHEyupa1ZydgeHLlDkf3N5PKVMg+
         nTkIYUm36eOCPCDQ9S/TqV7P5KhpMmHpY3/Bpv+yxGRbpe7ISdGfeiwAO8HC2Q8geayb
         swhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851606; x=1798456406;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lLU2uv0wVz7bZU4prlyvGwRRyNzyJoFP93N17YLDqc=;
        b=Y3p0OpwEpuQEpOOKrom9dyOVC2ORcWGwhN4hCG9ob5qFLncpWmf2Bl94r9QzLy4KN3
         g5uFvQByAKTT4SY12gfmgSPNQ7qQCQkuZTQfPzKL+pTbJf3AONXvfyXuL15CNtRgPYwl
         kKEa6OxWWvWOQ423neWhdcK1d9FlUTbITKw/XnXb2Hu2vAHeoYOwMuuyf3ZzEq+fbhnL
         Ce8EDuPBEIgmapB+fPNYN5bcowob2HVHeTjIrsqxFAjBa66ZqvgcTjk8Zh/5cj3eMbkh
         GqKkW97J1aa7Fb2AE3ZI8QVcNdCMVT5G+QH1gNTniJk0qwLIq9EkGWFtfyTRxNBZ0/Rh
         vChQ==
X-Gm-Message-State: AB4q+uEhUqudGViLiTuFrdgXojBzRTz5vtQB+CLPHpVAMZ0jI6iujksj
	MpdfTnac1uPC/27FeSP0mQl2PkLvcKiFNwhidCVed8kVIz/RD5dEKWACgm+hsqq0tm6JwJ6Ye9g
	t9nel+fpdSAs5wTTVU3JTWbg86LXKQUgpJjok7lcRJ555YEjbZHcG4P/nRl4ZVsOfBvXs
X-Gm-Gg: AZFdTZcCApeqoCqga2Gf6r1v9asWWaVjVew16KbFVnviUVs0lPmN77ZVInjlCpP3kPE
	cTBF1KPN+IWaNuY/K/fTbBvd2qTtDBu5FQ3tvqpzw/9tO8MGrxLqPkqn+dRSf9DKNcZqBYp6r2p
	ZZUUzLEK2+WpWl4SKZc7JXk2JAme7XrSradcoid0rP7rfDg+LeDazAJVaN/L2OEF8/sHpB6TvM9
	W/Dcz5Ya67FfUqkvLJ656H2zkSwzX3fdaebTyxR6tdyPswbnE4UFWNn1pm4QJgy5XxWP6ZnQ09M
	2/H+WrvYJdDBlJC485MdBrqc4gZmy8TYoKVlXNkEpZSaGweWQNdBTtBUgkjAT0NSRnwQ+W/gphc
	NwDsdRXI+jq7Yzory+pgSIVka6B8/itvvtRQc59Ka4cSYPiRizGWJR0Ram6rICxJ9SUnKNwo4Xl
	yxQ8DEuA==
X-Received: by 2002:ac8:499a:0:b0:560:8226:7a1f with SMTP id d75a77b69052e-56082267cd9mr33641391cf.3.1797851606514;
        Mon, 21 Dec 2026 03:13:26 -0800 (PST)
X-Received: by 2002:ac8:499a:0:b0:560:8226:7a1f with SMTP id d75a77b69052e-56082267cd9mr33640691cf.3.1797851605856;
        Mon, 21 Dec 2026 03:13:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3312sm168086566b.42.2026.12.21.03.13.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:13:25 -0800 (PST)
Message-ID: <cdcc48e0-d52b-4602-8962-0fc859ad9777@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:13:22 +0100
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
Subject: Re: [PATCH v3 2/9] drm/msm/dp: free the audio structure with devres
 only
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOCBTYWx0ZWRfX1AzHrKn9pA8g
 /2zk09HkqzMB33Tm59ILde/4DSxi486AF3KB2NnnzbeMXkgxZosyZq/kQ/2HCuj5NO5KM+hCOGf
 +F6s7niFOh/EO++c3I++1Y1WUVC1AJI=
X-Proofpoint-GUID: ErP3KNGQIG4dvHKXlHevLH8-3_bANhm0
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2909d7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=e_zESM2hX0Qmu-9m90sA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOCBTYWx0ZWRfX/9n0OwL3GmVL
 CGqU49lfRDnlZZUr8K/4buFud+5YBTiYYbyrGfL3ucg8LH5cVFvMOO5AHQGUnTTlNADZyo+aXs1
 2I37ge+lSy/k2wYuDWMI9Cj5U+yb9pP6jk1uPcZGI7a7+uGLBDxvCRKQVi0VgJYQS3auq2ddgEz
 4HdelOm6dfbgUG9v6Ba4E076Azc/PAyY0fuH9ffyOvU31CeN4jbar/Jlcsh7OZn0IsbzK3CqcL3
 TPdtSz33o1CAaAPE1+6X1oDegI03iMBNOApunE2unzPz9OaxrG2xSPOBj+UqMjcfwpGcxbh94GT
 eG80GzFj8Puywz0AEPx/mHaag983lJYLPW+pLMQ1gg43QwSK577jfQQXGbuUOmaAHO9ZP3iT/jh
 3xXFKOCTgpRseR9DUQzhe6VzXbTPlho3D76gxILCcjiFGavR9WGnrMEa32TqKNhRcHG33tMqTVT
 el837O8YPVRvBGmL2NQ==
X-Proofpoint-ORIG-GUID: ErP3KNGQIG4dvHKXlHevLH8-3_bANhm0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210028

On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> msm_dp_audio_get() allocates the msm_dp_audio_private with
> devm_kzalloc_obj(), but msm_dp_audio_put() frees it again with
> devm_kfree() from probe failure and remove. devres already releases it
> when the device is unbound, so the explicit free is redundant, and it
> happens before devres tears down the eDP AUX bus.
> 
> Drop msm_dp_audio_put() and the now empty
> msm_dp_display_deinit_sub_modules(), and let devres release the audio
> structure.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko points out we can now drop msm_dp_audio_private.pdev

Konrad
