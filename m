Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326798;
	b=bw9fET4mU5HHIlGAxzIJgnDj8GPKIoSbPw6RILkPUttpN1wVod2psi06rYbSerRQxrdX
	 KZVr36Tbr56GVauh3cV5e+4muBuhJIQ4vlcjyQBQRmdnrA9ROZeSOSrOos3HCNBogoXs8
	 xc4fcNCt6d4qduqoVtkk8cDRRbJACdDE2s8oiJBYaeYIvhGy4PfFcg78BT1c1OX6lgxdO
	 70WN+cOf7wEvmiICaKtzuziAtHCcyyn7thInbynL6txcClWP7RTXCKkieHB+q3Qbo9I/q
	 jbJ2PBCQnrmBXZPPqiPwpGayGFALM3yhdhkIvQzlNDxjn3nhFVAEilrNKIFBQYFSz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
	b=tjH0IXuTickPpuQBmBI4HRs57RQVXomKDHWWhmP6O7O3Pl3VedSyYOpejzDwyh4BCzwW
	 8ID31pS/evor+tIrnuNjZJzMlfwQiiizSv0/qNnhe7ucucZZl1IxhY+h4o0L9wu7xdRlc
	 FxOtr7G0QHFJE65jn7k31EwggwVpyxVNiii0CqJ0Wra7TrUiJH30Jrx26V03DQzX8iMd6
	 LgiI/rRCYsLFITtRQvN8SCn908jw3IdoI3GWgGtq01XLQO6CwLXO1FzFcF2hSEWZJHO3M
	 5j+FSoPO59LmYU/8DjPvCCLIRDXgf7UpyCJnyjWS8C/dQWVCHofJKbEJwww42GyJE9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bDMRH/VY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD612606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD612606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDMRH/VY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9DgD02932579
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=; b=bDMRH/VYfbggJcn7
	3DDLKBI49C8NJ/FLRrnn4NW5hlXoW+gddi+SzoiaD/XhYUWt9QMx7iT49LxLMz5v
	fslAy48cmhI+8+M8TvwxrbxvUI3WmLzOhDFsOO5ePOgvbXbiqOsAbEeS338FqF+R
	bKmummVcOxVBnDWt+fADX0uafgMMlz1xsmBN4T1tZK/OhwCE1ppVRNVuiJlnK92h
	b2TypTcYSwRjrYiCHo6pZxzvoHfHWvJ9Yv9iN1NZfAgCyaYhx0VPTN/Ulq4Ydm5n
	kq1WDartbvtR7WbuKZTYIsCtF+yorkIeluwtGYHi72AMtZ5VH2BvUoYqHzzfVMx3
	KsLUag==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51d08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602cdecf95so549871cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326796; x=1797931596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=EmagzuPyrEni8KExBZvq0NY8HGSqmoNiqqeCO/0sJbXVwjwjKzh6lAnSnhS38XX7o7
         JuBra3uMwRk0Di+iLiIc6UbwcO45QKe0umMVyUHD/yOWqYXehCLG7IeQv7/tN8k5FtIZ
         t9//IghbwO1LdOvbLDZ9yY2fybI5C2zFCRXISlRP4oSmWCGoqNfsyQ/sY5LrelgSY9sh
         FXYe6e+wMXMJSs8nwmNtA5g26wEYK8rjnczxbQQ1WXluhzATAg2PGQqAfCb3V4XTpfet
         b6tCvskO+016g+NbLQ0A90O/Te0uKFZfJc1CWpNdDo16368z5Vh0sBcxndFUTGnxhtA5
         kXog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326796; x=1797931596;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=0UrwI5vQuQEyBUQWSKjMaorb3/Pa/BRycQaQl0elmJX3r6dkx1yP/uxSH8EhEV2Rqo
         u6IBSrRb8YlW3jfouJCwUv+ZSmPM4bHAGzNAuykipwgHMrdUoTrEXhZOYxzpLAOzSCCI
         hq/rfylPGZ3/blr3Vvfg3lzfrkTEu+/BJO3nLNw2jb9yHPnR7kFfL5weoJYvG3zy1SaO
         XMHBsz+ovN9l/UFD5YYoW/oB3DXmOmzsm+VIG6VIdO0vZ4VavAXVj4hSPVf+RjMRnbEZ
         MdCHMJtm7QtldXUaDqtYaNWL62inGx9A/LYneQGDMhTRiK7K+0Z+G2tjU/7g2VbNIfB8
         1zkQ==
X-Forwarded-Encrypted: i=1; AL+hErHo+rIn0vkbLXM3sR5UeV4W3uYKUFTC8OrHyn1zu7AetTNAHWSB8a1cwpJBddbKzHrCEt2vRvilzwbJcGvm@vger.kernel.org
X-Gm-Message-State: APuU4Z/IWjnbzjdZRrb8L3AZMc4SJR5FSwWLPasleyuFfIKN7rQ9NsFB
	yoY/vAs9aJD/buk44x6YVQbeBRha5xYCO0ioBGs28MPvHD1ZmLwfO7s6QVFW0ADTn7XxfTlXJyh
	iePiSaP/pVjbpBnUdkS2rjYl7P5jHMD8cHIEY9vOa7gPYF69pqwtfy6eeraYmKvJnhUl7
X-Gm-Gg: AZFdTZeTngnUs/gUbNJby91FCLJrUG9gK99fu6kSNGTmCdeu7JMTn2gJNyeMWJTs2JW
	AsAgNBHdpH85zAPY+kgnYRJ7NVrBSpt+x4y/xrvKRxnUxg8D8NMwa7UWlLrCNe23x0tn0lTkVc8
	pzxAz2gc0C2qdECo66XTt2LeLwwX/B+u85jDkQGbIFDWUxGnbE1b5TQgIvADzFEddAzHo6o1klQ
	I1CTDXuZc9p/BUqvtQaUwYtBJakF26ocoM1UQDObOwx03+2SsyBNZ7sj7altHLUHhmVXqw0vOZ3
	1tYnim3dJxD75ZaXWP7UBS4YqTleoATuC1EAD6ajUrembVC1RCEdiQWy2YOTnE/q6mo/9mRe5Uw
	OgsfjOJPfTZQrv3NtSknkVV0Ml9xblez2Z1Gm5W0WaIrTLc4MM+dGWRA7bGIl595+EWodLNY=
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695621cf.4.1797326795837;
        Tue, 15 Dec 2026 01:26:35 -0800 (PST)
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695241cf.4.1797326795274;
        Tue, 15 Dec 2026 01:26:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee14sm35847666b.34.2026.12.15.01.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:34 -0800 (PST)
Message-ID: <d6fa30f8-8e0f-4385-a7cc-0b3891c991fb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:31 +0100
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
Subject: Re: [PATCH 09/10] arm64: dts: qcom: sdm845-google: Enable 2nd fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2107cc cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=TriXAu4JL0vduCoyu00A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX9tCjBAlGi8W0
 BBAAhp2kmb6b9JjoeyI0e73pHDUV0z+b7d1TKEju63QFYCDXxc/y2eW8yq3Wd6CyWaZebcLj0FW
 kjrBWNlCUowVs5OQ6XvZRiT02m1e4V0vq55uAXjrxQ0LBelS6aoXT1lGBo7j/p0Effn2MRXJ9KQ
 PAJw4go9vhC6HqlRI0z8tRE2OM19r9ohE+3TqCtIFdsusuLxrwxLvjZGHO2r/UBkWHsEGKJwDA/
 dDfXzbduKEk28wzAzFfp1JKiEO668snK1SxynnhUV+ImaH7f1RCLRHK4oGlzgJbPD3e8GcpXu1s
 JMnySTsXtZpYbB325AETIxjgvvBwW1bCSa6zjPfqOQ9lNSfzPkmDif/7MF3wfiemSZQsVSjS9bf
 hP6M0JTCMg4Iuhav72ctBPp+HM3qrqU1KNssPV9SH5udfUVnz2C2iP9q8wTUmAQfv3wHU0kmALn
 5RFMgqOJ+fVcX571vIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXygJs+SvkCKVz
 1+A0N9K3uB8grzPjtnxUCtJWiOqoX4s/AMM63dcCUONDXYh9g3PxuYd2Jovw2ve2GcFtHQ16n3j
 vuoYJ5swTUA6LBVhvW/w3okQrOlID8k=
X-Proofpoint-ORIG-GUID: x6Jen7fDbxMMVaimdREhSJKR5d8ibSaT
X-Proofpoint-GUID: x6Jen7fDbxMMVaimdREhSJKR5d8ibSaT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Pixel 3 and 3 XL. On Pixel 3 is used as
> a secondary fuel gauge, mostly for purposes of Qualcomm charger.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
