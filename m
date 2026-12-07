Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648826;
	b=1kq7o+7U+MeP7ICcGoA/UjO7/D8AOolb7rZ8CqijAyhagzuEMUYmuj+xkKdjKPaZBe2q
	 37vhpPsOg8TzU6rjUQ6nKM0axBlT/Hc4XbdclkTcUqvUryRCb+6RuJLYztWHh2W7Lv7eO
	 fh8+JlRSKuWgo5VdFAm6UFCTQdOl9sP0SzeP9gJdrLxdG5CpApOexmuiYqU4HZvoa40D2
	 XtwmkYsgp+NUDL45NwCuSFxsnhUb9tsdnbeebQe+18fsz8S47EqzF0e+z5pcACFCttfsZ
	 BcZJdhCbyR/jlhJO95wDsJO0Nb/a5PxLJW8NynrIz6r+wODaM9NgujcG2h3icRVmjFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4qAOo2x090p4Wl4jxhZJwO4pvl9AyC5+vrr/6sahD+M=;
	b=bm26tjliFN4fZlOLxcg6MZgasDfB8CpurzUZv0fJP/pm1sAcgJjWG7MWZF3KutXDLdxW
	 JHB0vfgnsJu/uTR/+Q8oFivYkbuhy4TbKe2x+xGcmXnY6dC16t9GdEoqcSuN3+nTMKzzt
	 qQfaHNJZNby6nyZ4b3FyIuleaWvYGSKgwFWLO5pYRjmHei7vJAPJC1BtxruxCE6sPVrhM
	 aOQMVA+Z6inUuqHIWCkHE4+fkuDVPLm106bjZpgbtsIjr64s+ISBrIegI1DmHU3a2yEtY
	 EIl2fSCCdz0kEmDjGOv/jZDeAxN7bKTdi+LJ/2S6ZPhunK7o5eYdO+hQBcX9V1GxEWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+IDY1uA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yb5RXb9n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35804606A321
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35804606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T+IDY1uA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yb5RXb9n
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7tZr3530212
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 13:07:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4qAOo2x090p4Wl4jxhZJwO4pvl9AyC5+vrr/6sahD+M=; b=T+IDY1uAXjR9bNB+
	u7OfR9PMRDsczPDxVGgkMYulZ+ZG8ivKLw40Gn3bqGKo7GTBGPzdu7dAgqCj61Z4
	DWehCfRomaIULcIbYm5oFflIxR02MNFutJoqeoZfeuerdypAmbhKpcZ+8igi9PCd
	mNnF1pllEEwu3JBbaCSfJPFB/Aj6B5RgfWWHlYKJXgH6MQvdFv5B/tTKuf1i2+Io
	5t6I9t8ByyCp9/fcGgrMBqWsjiNey/DxdLOMBB6BJdVhIUoRuOpY6LwFwfP0sPKG
	5wLiKk5+0Oc6IZdHpIcbIqw7XjnQQ03QxrkkhPweLVXrnv0rTwrbuAShE7GPUhFF
	47nDXw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh0ggb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 13:07:05 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-77f133855b9so164941137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648823; x=1797253623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qAOo2x090p4Wl4jxhZJwO4pvl9AyC5+vrr/6sahD+M=;
        b=Yb5RXb9nMDwrPFR2Pq5W9n8wJFqSdlIIFJEBzHjnwj9eI8G63GVRuC0eld7JGtgK+E
         lJu6zvDa7TK1NCp6J5qPiMqAzFIn63IxZR8QCD6mTeVqA4f60XI2w4agjPuVXyaVGZ24
         HCya1IGpKLUYbIkdP6/8tmSuH/mpuQQsr0g4z2hZXrV9V7kZycMqw1ImtHVoOS071d+G
         Sz10NVWT3UBlL8j8YQbgpIiWWWdRb56Ui4cbeKqMK5FUZZSziIYpmHQJ0bGwVYWkkBrv
         TpA2cvLwiPyGspPJSB8gWWkL8192xK/o6iu6nTc726pBTdoIOhwlIo+qiafgmx524Dyf
         u0tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648823; x=1797253623;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qAOo2x090p4Wl4jxhZJwO4pvl9AyC5+vrr/6sahD+M=;
        b=HagSDMdT/4QicTabFFngWSXBlG583eGMUQoPbr2sMwDykSQ3BKKYSaWtp6cOiECy6d
         2ndCrKxPXkjMxLQTqFAOb8N0n41npVELvtiDLjs6HYSpBASkyfYXfenyS+DwCixkyAGH
         tB8B0xyE57yYX/FVqDJdi5JtDLYkp1XzyRcHibO0JCQsusIHgqOQJ9W4L5w5N22dFHoX
         oIw/T0R/ZNzrFG3cA+wpEq0o3I1IjCnLiAltwV7kIB3v6PzfUO7A67YHZljBZJ3CRACy
         oydJAeuxUseQQbQcEtfXpUe+D09mZse59x4UKQ+HbdMEZGAL5SAYXlnhfFtBRU4D9jND
         PSew==
X-Forwarded-Encrypted: i=1; AL+hErEKz0iuitpSfBQoHH8Ex27YEoYDpfr7+xFm3kB0XvBMKepAdE2ZVm3AjYWLj1f4GimB1yqyHHCxG//8uhXb@vger.kernel.org
X-Gm-Message-State: AB4q+uFPfZgqnMdTDkZvWW23dEbgyhyLdrtAvP2Z6cFs6FviXQS78Dc+
	c5jDjJWbpo5z9Pi6StMGknCpgnqZrC9eElQm0/8C1R3jx4U3FpCyliag28cgzgKdA9W5g0akIKg
	ZBvpMf4KsIqdINhA1IiuOU+9BPJblkcKh+ec4qqsfBSKHqLeHhlLV/IFNHEAq8FQQ4eMY
X-Gm-Gg: AZFdTZeAo4NqGMtobn3MHOnS8pKp/MSF/MIq3ojMrWlWNQ2iC5WZXg+BYOh83KtYQXP
	YZhKc1suozWhHaGpk5HREioxEUEAeFDLal7c8+9yhZ4TXD98hxp+pK7/OfePMcX21QHuhgGk0Xl
	ucXh6TfW9ckLtcbePwRPW2ZCnkKex5K/wt2WKKGVjWh9fBn7Kjb6S/oJwm8uEg4Eg9IGs9A4+ST
	YTq1DgB2vC0jXCRCkX4i3RqL9GZOlnCKMvJfS3X3zZwDsYY7M1B1bPV1C5mfWLk4Lvsh0o0+nAs
	CK9xYwY9Y5aknxhf6yjgSu0Qzmf1iQhBrlKDgG7JgBMB/NdrZMVii7UNch4yIc/V8NmB57LWnx3
	VZ7+7wIt0q5MM6yXsyQcqPvQj4rl3WNV5hWF7vzYRSMUT86ooT6+vmcZ5A917zMoKoT565Q==
X-Received: by 2002:a05:6102:6391:20b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7daf7046078mr4976893137.0.1796648823462;
        Mon, 07 Dec 2026 05:07:03 -0800 (PST)
X-Received: by 2002:a05:6102:6391:20b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7daf7046078mr4976742137.0.1796648820992;
        Mon, 07 Dec 2026 05:07:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3f85sm3174309a12.4.2026.12.07.05.06.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:07:00 -0800 (PST)
Message-ID: <163d9470-4503-4b12-9f2c-fd2db3bf7d57@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:06:59 +0100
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
Subject: Re: [PATCH RFC v3 2/2] arm64: dts: qcom: Add a minimal REDMI K90
 Ultra description
To: Zhang Jiaxi <Z1529105815@outlook.com>,
        "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
References: <20261021-b4-warsaw-minimal-usb2-v3-0-9f4213ab83ef@outlook.com>
 <20261021-b4-warsaw-minimal-usb2-v3-2-9f4213ab83ef@outlook.com>
 <7056d429-5bd8-47bb-8c9a-5827be7c6279@oss.qualcomm.com>
 <warsaw-dts-v3-followup-b64b1a68818f5ff0b528@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <warsaw-dts-v3-followup-b64b1a68818f5ff0b528@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: fA7wwUn1rsaX2xPnEWcO_nBoXPaZh-VO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX5fRLaUOEXcGg
 OfrBZeP5f2ShPxiIzl2LoPhigoAwLegnMuuGQcsTG6PF14dawgxGP/EZcaGm55SmzUaQ0tUzJBk
 tQFRAPsZy193qBdoAaAb96R2s7yCMBw=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16af79 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=cNoKYFeJyS4W4/1HdvzxLidmn8o=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=vrRiYSO2ig23JJvXbSUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MiBTYWx0ZWRfX3lAfX9AzrYKS
 OKKn95vGqttHP7w/yjlsSTdeHlgTTGwnHGRIIu5ZnZtwYAoLmZ9wFW8ROKYvMFqKM+89NlSS09J
 oe56+Q66CDEB9Jjet2rjEmik7VAw+Ae/w6BwQT8i1bg63EloM7Hwv07Dae8g5gFXEonZNC3Bsm8
 uH9OulRHkTPvxzFX4NQNm8RQoPiJG3mMi5HW9GoytSQUwluVjpdrP0hq7u3hs1FU9xifaj2SpaW
 SLJwLv7S2QPJgUe0d20vqfEvSbrwfUO7rMl12jc/GLPT4cDnnbi/hw9j/1gc06+bxBK72vXKXdn
 lCWD0fk7Q22afKUeRNsiw0+c7NyQG6OH5ejt1C4Tjxk3NroIxRDOo2q7XSv+7UEvdusgb2F7xHv
 /6HzsSvfd7WxAfna3DHrS6ByVg8D9NVVTGkPqLVEJdlFo4IMJx+JH+kfNoqq5vNfKKmIFg5FKpz
 kYtxoe3ysm21Rv3hhQA==
X-Proofpoint-ORIG-GUID: fA7wwUn1rsaX2xPnEWcO_nBoXPaZh-VO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070042

On 11/26/26 9:41 PM, Zhang Jiaxi wrote:
> Hi Konrad,
> 
> Thank you again for reviewing the v3 series.
> 
> Should I resend the series as a non-RFC v4, or is v3 already queued for merging?
> 
> Please let me know if any further changes are needed.

RFC patches are generally not merged

Konrad
