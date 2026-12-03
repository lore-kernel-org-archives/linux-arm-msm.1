Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299144;
	b=XCo1RZ2d89IvpLS6+SSOYTzSVBsFTLImbSAUROHeu3d3uEkChdFtp1nQ5t8qFqvzCiWI
	 1jpbXQr09oGqxQAGQRQussopluiLsuZVQNfNuSjjp1M+Yi4++Yi1NCjD2GVNDQSWL5TTy
	 Nzjv2V956wjSIjWEGayxZX0Ls4kUDRW4Gxc2LJXwXenITsaRu+HA27oskNqUPQVL8ny3a
	 JDqKsLGnlbK3WsRx7ThWMbKxrA0t53Zr5YbE+QFGI+k6HioFUDz4Tlqoqgbj1ASfeZB7L
	 qTyHHXeZOvj+6Brtg+f6vHTn21u48fEKvcv37mp1j8DkNFCf0OfnfBmmVH1MBevnyqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
	b=yy8h9/zYIdPjKTyRQxWApdbim/AUFDZtpa/u32Duq7SsdSXyyLzO6mAZUoqUGLPf6b/P
	 f0h9X1nVpHIi7VIwhxDmx+obE6hchoErIMqAncwZnxHGL81K5yTlFdPXL2kbd0A2yf4qu
	 GIJrJgSui7CQKErH/mb7eP0Jtxe/XC5DZsJYmT+Ke0+llWwiePFQWxI9ptHjvpshYco4s
	 QUE87UnAz5ZNYEBcKBuRfbJ4StQLnJdnChb0rcl+E2E3TVhUEVDR0aMOYCwyCbaEd2qNK
	 hqavWvJ5dbeWTHw6h2DJZNv0MVh0nziH+n1TQw8/XsguFyQzXXMirR7xfkaXK3mNoEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DC0606A330
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 11:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DC0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHfmGqwi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dh95Mfo+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVQh192064
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 11:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=; b=YHfmGqwiN2gRV5EC
	KmqzQCFESACvgfSeYRa6tkI42VptVZw4e19diGv8yZlbVhYbq2Hz912k/ZW5bC6n
	ELhVwrYTbAgdJvliZe6XGrlLfTZW90MjvQYpPiqX79Sze+DWRyJACyd5lIrUKjPE
	nZ7a/87lUEpd8MbmB5MNZqPXo94nXi95o9yJcSUHXQx1R80CDDUuxpMzb51s9Wx+
	/gUzOng7PxuEPs+SnGq7kKZZwv1N/V/mPDeOSs5lGnamGPyZMqfv3PPA8Qpr1I5w
	wFe0SR+ZsHA1X7gHH48wkDP65IJXj68vJ/NzcN88OdClyNInefR81hOSLXjZSDdX
	uZ29xQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrfe2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 11:59:02 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so21604641cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 03:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299142; x=1796903942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=dh95Mfo+KG76Udh0vu2VKMnWm9P01u3PXu0ablyvoxi+KD6mHbphgoddd1A8KTwVfO
         UgKGSJi5oB6GG5OsMkrw29jCQImvYB6hzOL+yYA+izZCD8bcXKblpwhb4TU5e7VtFEfP
         FhVnTVetgwDzuFdJp//SIpMhP0RluTBNSShFswIdqEKzM+PiwjZhcCwdiASa+onWDY3Y
         PqqGcY41+diXwY5fGja56AXxvF9FQSJt6ON9BOPzUOvKYg0nMRTwwG7DRGB9vKB1QL2N
         Mx0JeTJtANPjVUL0admQv2ytEkk0jR9VXqHkRmWZMjW+//dyFJbKp0PpSwU8saBS5hob
         DoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299142; x=1796903942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2AHtiiMzWKMBfGMFsrUaO56FxgYw2AJl3FUb/nx38jo=;
        b=FVQFpuo6S7S5okR+WmGwd/GlL00gev7NYXQdCAzazxXzsQWEJ9SAHvs5HGwlftzfDu
         1nLGApLrOXRFZGnpvXA7Of/0xNJPu3ctqJWZFU1upO/BZWPWw5PFfdGDB7sVLZPLMEmN
         TUq/PON8LAYprtyJMMI0jlvhj8nx1YecLf+18kyHjSetVIhuBNdCyJ1PwY0s0nq1nNNL
         NIA+TgMqUI89fMaYwJ+xipFrO3fVA2M90Selb9pN0Fp80g3rDo0HNRolbJbbL0fUtF9X
         wzhET7muuLKbtzIcVHm5IT8GRH5mm9YGtAqhDwISwksc3xD6e2TKh4uNcgyWiXyVpgvP
         iGxQ==
X-Forwarded-Encrypted: i=1; AL+hErHfbEHmLR16mQyRthnI5huN4lVI420TDNtvjSqaXx7shLUaMUXcxggrKTFDdlPP5Cf9gGJUTsWYS8Dr5jXv@vger.kernel.org
X-Gm-Message-State: APuU4Z/VGx++Mb9hcsSjR9yIl7yHXGxZOplRSwUB6Q+8SmwAPjJGQmiH
	B1ze/LFV2o7hMWsQ+XFPXCbN9dZYKM2jgPlyD4VdBoPNbyea3/DpCyfkEt3MD+hLPuTyv+Zv0oW
	/ytbn9ZwDACfmwPC9FFNs3htr/BknA4MWtEKU83M9xbjP69Gy2TiOZY3aoSGGUmATfNbk
X-Gm-Gg: AZFdTZdtOOiJ6P7lp6l/18RxKjFXXlk5bRtky5zzIsVteSue8B1XeqXS0CjmkfTgIhK
	EfcbjptV/LJGD27WVqcmjmz8UzTCP7k2emY0xiWVXG/oPWvrx5u1hVmkislEzPGI4A2WXO/DYLa
	ik9NzKbcLMdPel3y6QR5tIfnzkhmKlSOXlCO+tRfMaMAjo/UZHnWr82vReR/APq7F7dX7mPJHzC
	B0jvZx0/xDDLERpWNZzRVbDR8JQVxhY8dc8Yipdk6v3Ufj7jqp6ufebW8PMGRVtl5s730ukq7iB
	GfkawIhgY2nSg7xYbCw4glhypZhC56tf7jUq/HSzNL58mBhnElNmBYHh3hbOGhqqVihMRtsDIE4
	gf/ILvM1kkeBm3g8HajY4qJ/kDmTnRRzyJP4OA50cRqZAvS6dMjaA8TyOQm8vTE2to6JZCQ==
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847401cf.5.1796299141780;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e2ab58127mr16847141cf.5.1796299141295;
        Thu, 03 Dec 2026 03:59:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae661b3sm1447819166b.16.2026.12.03.03.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:59:00 -0800 (PST)
Message-ID: <1e91ce1c-3774-4d47-9792-a483a95413c2@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:58:58 +0100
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
Subject: Re: [PATCH 1/3] mmc: sdhci-msm: Enable ICE before enabling crypto
 support
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-mmc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org
References: <20261022-qcom_ice_pm_enable-v1-0-f7a84086c651@oss.qualcomm.com>
 <20261022-qcom_ice_pm_enable-v1-1-f7a84086c651@oss.qualcomm.com>
 <20261024182904.GD2553@quark>
 <172229a8-a4c5-4103-a38b-e4cce3f18718@oss.qualcomm.com>
 <20261113035858.GD1742@sol>
 <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <304e72a9-2def-40c0-9314-0b7413e45e17@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Eb3YKWoLwdBrWw0sD7raPwrvC2XuHlpi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfXx9spV2FWbLbq
 FJ0qZxVjkQ9iVX7uL0aXF7quWX19bBgMNmiGBIBJ1aYGjqOyjZ+6GJveaA/+PirrMVQOT1rFrg8
 bv162fpc6bjxa9PnCA2rGo4vBLXl1EY=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115986 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=xHN5GHsA1Xz9UORGGKQA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NyBTYWx0ZWRfXxdlVEuM+NbR4
 a5bNrSjvukWdmM47l1YTy9GM7mtYWvVCAhJJ5EbAL4Hwav2vqExM+WH6Hwe8NFYFYeeMU/J31ig
 3pfMps7onh6Gag+IFR9eVHk7cr82cYiSTikdkwwMiZgNlssLhDYNJ1nMig7hsMsvFczLy0l48VK
 qAon57gqUaIfj1CgYjpLzym0VzHPERfMW9sxQFMU+UWSz8FZY0kHdAFHfNElLrTvnfExTH8klby
 LAEcNyNFOF6Vd4Qc4ePywHp0N189pwitQGtCZfO3c1QaHf5pubT8MEt6Bd/AVJMz6ISEO/RciZT
 Y56TZgIQZaFTr3R8L2gKbHE2O4iR/FPN+oK/77w+9/DYeHm0VRGAuRMLx+tszhT0DgXMWyGWefJ
 i4DGDFyV3/moLw92nUN48YKTHljrnGcOvGl+7vjvOqa5i2h4JnUadXL1JJZ5MH8NjWjRuBRyzuz
 TnF5CwCRQ9IddHVhxzw==
X-Proofpoint-GUID: Eb3YKWoLwdBrWw0sD7raPwrvC2XuHlpi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030047

On 11/16/26 7:57 AM, Kuldeep Singh wrote:
> On 13-11-2026 09:28, Eric Biggers wrote:
>> On Thu, Nov 12, 2026 at 05:00:56PM +0530, Kuldeep Singh wrote:
>>> On 24-10-2026 23:59, Eric Biggers wrote:
>>>> On Thu, Oct 22, 2026 at 03:21:50PM +0530, Kuldeep Singh wrote:
>>>>> Remove ICE enable call from CQE path, since ICE is now enabled
>>>>> during SDHCI crypto initialization only.
>>>
>>> Sorry for delayed response as I was away on vacation for more than
>>> 2weeks and hence couldn't catchup on the thread!!
>>>
>>>>
>>>> This change makes the low-power and "optimization" settings in
>>>> QCOM_ICE_REG_ADVANCED_CONTROL be set only once, during probe.  Is that
>>>> correct?  Those settings never get lost at runtime?
>>>
>>> Yes, the low-power and optimization settings are set once and are
>>> retained over suspend/resume cycle.
>>
>> What about hibernation?  We recently went through this for keyslot
>> reprogramming, and it was established that keyslots need to be
>> reprogrammed after a hibernation image is restored.  See the commit
>> https://git.kernel.org/linus/8b190e9c0b36aac5
>> Doesn't the same apply to qcom_ice_enable()?  If so, this commit breaks
>> ICE upon restoring a hibernation image.
> 
> Ok, I didn't verify hibernation with this change.
> Let me verify and get back with results.

FYI hibernation on qcom is at best a PoC at the moment at the
current ToT

Konrad
