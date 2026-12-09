Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821637;
	b=0x3qqg91vi67zeFdLQpOMDq/S5zo4W+PtD8v80o16ICnxBh/hSwhUMFwNMbtSIiRojY0
	 JYKaKfPf58QnZiiTpqh9QpAxmT6jF7ExYJNhiI53gemSWSd2pqd1AJ+Ttnc4IkHKuwvJP
	 MfDpYsWErY3J+HOD9C3jtVxXBtdT3PqWwpmupNEmK+A0lwgcoj3iAxv7E6wz8945NmKze
	 p/SSJN3ARtDg0DvOwofRvtG5TEuz/agbHxp5c0CsuGaLd4Ix4FN6EKTJ7sh+OTmhxq91X
	 lBxO6FQo9bzqoQ/zJy0TeEpCCHxUqYEofN0u38Y9ZeOZnZzXrizYGSTCMHQBzTWeRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=;
	b=AcZ2UHREq/lAxQNwYx2CeySFgrULV85TvkorLldZif3zbk4RoV2VI3vYHQtoz/EIoUAy
	 AsV5dDZA8mtCGux0i6yFduLoLdgMA4cUyUVjXRjlGeGMAanZOEquQzj2KoZDxhH7AWJAP
	 nAAw4QkwPzX7GVApyk32Fbv80MWZfPxBkyyjhTpZ2zF2AygfhyE1w/TvJOZRqQ2ItOFot
	 EOjwgIBHgr4lmX5ai8h6a96M8DX5vDdHCm59zez977d3Qi4T052ZjEr6qbhUJe+xkq4o+
	 K5/rKY+ynd0XOsf2RO+kxMgLwIomS06MHtlK6vmkcT0/R6CJdeUF8J5hWjKM18KbHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFXUuC5N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxvA5KSb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A968606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A968606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFXUuC5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxvA5KSb
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEpZj1063623
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 13:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=; b=UFXUuC5NgSgATw82
	hU+rmDQFSdU4Dogz/Fu2GYGbG32IanFaHIS1cVH9gE88b00vD5If4WhvWG/6VWzw
	8kycMq25K22FbCc8WVlNX5pHBgvOvm/wuqSKTqQCDADZQJnqULBUm1arOy7Jt0El
	MgLae9JLl3X4yByEO+hLSmCefN7nXmErpMpgqbSfLUrW+IWqRlkXgNd9iX6hD4Am
	94MZWKYBy/YWDbThFhYmQOGfL3N0gUzGbURGW3iOoS81YbmVBljS6gJiLVuZX3SK
	7aIOspqoN60/zU89CO2MfvGs/sXjPqiFJgj60dX9wFjusr70Ty9BqfTFY7bsCn4c
	4Skwww==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrcvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 13:07:14 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc2c798d76so15669137.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821634; x=1797426434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=;
        b=MxvA5KSbdA43Coqjn102xorVDJTnlRgNny31DVYQ9CSETx1mJvFaVjFzA07eDi4Umy
         VdsAdHzHsDovZnTmEe+wVIjLoNBIQfNlP1mEekNIG7uAt4LbxUyQOsnBuspMNmjHPqdc
         qi5MS9diVXwEPhNum+AhO2IJ7hOIlCoDc4axyKeOdikoRTwOf3gCOIza0cA+VhVegpzJ
         7Usky1jnwQRyZjVYmKSKOb3QcRWMkSfJOqbZ0V3HfdRCOrjwZWSFLDrdQq1kpbopoe3C
         ub7Sc+IofiOzBlCAtR4PvX+XrnNPwTszlMRw0sUrhWKPWxvo8gcDDGpdZRlQkSOSv7b6
         G87A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821634; x=1797426434;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=;
        b=0Nvs0VEWlvveD3xKjHGJWfSn8o318tHDPl1j8bDrkwRwItv6kh1cvVmCyEoqrc2H38
         +6BSrkUllgoSnNjzXTxAFzUMbg8k2pUo1/fre118fMOzHLGTSR3DAr9iMy+SsOtWbavU
         nB9QI8EGJ0G3opWmhBdJFuiqje/hNJfkX+Ou3gLq+DgDzm/vvkhoN8fhYVtOQWUFKV03
         rL5z65eOsG8+DwnCp4Gu8TkgO/QAeHt3npVQMSMvsLwu95MlYPKm/yh6btvEDX0olGkb
         RGrzUlnPkdmdcUE6NTDgBkIdN2SNr9KzoS9zPfK1DYNEx8oZxZrK9sip4MHPnBvKRklI
         ZuOw==
X-Forwarded-Encrypted: i=1; AL+hErEbx5d3FRb221iHbqWRrygzxyE5nSF1ef0SxLC/wbPgt+h90M2kXT1+OzkP+foMIZleNi3McqOGzqSUSipm@vger.kernel.org
X-Gm-Message-State: AB4q+uHRVGSsCUqbXZcYENbfDBATOmL0LDJ7R+QZGx7jqgMvvqtVC0UE
	dY2N/pOt90kdNJEdtc9UX+1oZhysb8INedfiaOxxjNa3FSRAJI25vtZ/POzMZBl8HT6RPv0gqH1
	J5w3t1wpYownw3eFnjJsHLpK7jyNqzSuY/ydrx0gtRZX2poYoIVFJI7qKkYD/+mBzBEUdjZia+8
	YF
X-Gm-Gg: AZFdTZfFRYQgopPW3DqMPybVNIr84Xq5HXFngJ8AcMMEotUxMmov/Pk9MSSXqNP8G5m
	t3zrjZ728AlimXTgUCerKPVbKqUCnE5++53zbOvk25ejsJNJucZa6qx7IIsG26T+eo7UhILFB67
	Y71p9cbrv/1YE6SM607JofZof/yJtietj8znpq+N3YwNWJB5DYcybmVYUgTyo5YVNo6RHXGCrrN
	PItjekgKlSUNGuYeOsCjQRDDMiOujQHdxRblJC7xBw5+oYUKVxOSlZ6F9x1B6ryEuUVQ41wgv0x
	VuEMlAOsCLg79jFswmwrzflN70KKIRu1sOA0eZlfm+NxOPTnrGL0baSuYjKginrmornb3hDCpSG
	L+SDp6rJghg4FjflBreJtqaTzFdkc4rMTvS6IZtpglhhIc3YQveO/LShuxeDgAQ8Tkc9ocQ==
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr298126e0c.2.1796821634330;
        Wed, 09 Dec 2026 05:07:14 -0800 (PST)
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr298068e0c.2.1796821633823;
        Wed, 09 Dec 2026 05:07:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98e83sm75659966b.81.2026.12.09.05.07.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:07:13 -0800 (PST)
Message-ID: <10e35f12-e353-43e4-a9b4-bdd9ff157ee5@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:07:11 +0100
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
Subject: Re: [PATCH v2 2/2] soc: qcom: geni-se: Silence firmware load warnings
 during probe
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, stable@vger.kernel.org
References: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
 <20261209-silence-firmware-load-warnings-during-probe-v2-2-191c705985e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-silence-firmware-load-warnings-during-probe-v2-2-191c705985e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b195282 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=-QKQHb-WBKOfA2tGukgA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=zZCYzV9kfG8A:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX+cV3q0vqGYBW
 I9c/uVFhTNJ//W7JM1QPckh7MWx49gboJKeyM/EPj6hDfOapVJoJPAVrH8fxAffkgUavfnzBta6
 5Z/v0MLGeyVCqQcWfH+7XmqxZkJX0kc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX4t8hMQzE2WxS
 ZS6ydZPE6DJw6bjs8R5aoD21IBaui3vzJn7fFmb/ux3jHzzGwl1W8+B0JRDs1k2kcvbPDeu5gBh
 CDHPcTvkBDbVNcY7mJiSI2VTv+GCvPO4VsZFE1C/4SMeWNitWRnbz9NJtc4n/YrjUjW/CtSGuPx
 l2lBkbg0mUK5a1M7xA0qjNIFZdJp9zlf2uBfikfGI0VbiYpvB5HzIF1HFmjA9RBFrukH9AAYdI1
 /jERfrJWBzfp1cyPwhjEvi949O76Ue6Izc4lccO08vlf/O5JJpAIvQSZmx6ysTqZ3vFROhw9Don
 1ub/U98GQfZNvHWb2akQIzzCjyzZWvp5sdr4uDFEqrhx8zYOLDo6I9CTi/nUP9ZOQZZwphTUKi0
 ivM0h6eoFzfLKiQ2iH6y39f2wq15vAjOgAEdqC3tYgcZc2aCDgnSSWQBrXZG3YhK/qfXBAxqkNc
 kJSXcGAbriUCnyw+S2g==
X-Proofpoint-ORIG-GUID: hRXn0huBztuQy-Bp7z17fgva0m4WOc5r
X-Proofpoint-GUID: hRXn0huBztuQy-Bp7z17fgva0m4WOc5r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049

On 12/9/26 11:31 AM, Viken Dadhaniya wrote:
> GENI serial engines are deferred when their firmware is not yet available.
> The firmware loader emits a warning for the expected -ENOENT result on
> every probe attempt.
> 
> Use firmware_request_nowarn() to suppress those loader warnings. A
> missing firmware image still returns -EPROBE_DEFER, allowing probe retry.
> 
> Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
> Cc: stable@vger.kernel.org
> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
