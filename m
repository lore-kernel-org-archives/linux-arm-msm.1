Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980694;
	b=nX+gdbqjWMnfHEMtxU2LYtEqrMZHNGFzybQGs8U5UXGBRKdtyOvDAs5eRrVTvRd8xVjw
	 sm+s0oGTgKh63txd57xtJDQjnJhwkIm/HlKjYNBxTbw9sZ0ADoN5Y6d4xSneRnAWzRGk6
	 HYeYYf+tpUwMR2vw2eQs/8ZzwjHfydQgS5YpOyobFixiSRLuhP/z3za4aUauVvpgFCA6E
	 wTgz7dxnLJN+JvRx2o0iM/x2hItpiYxI4M6o5GQEavi0Asw4WDavGw/8EWcaEwVqGVDgO
	 qP/JtIb7gvPJLslHYBfL+lccH7JieUijqJ+8bOUn0VbBuie/24HRJvH/M4j177NQEZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980694;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=;
	b=47EbPwTiaQNH7RaqSkuNLyVdo16ZNBGZ6pUJeaOz7DDNIjqJ/nHgINdS6uoDbEDI5eGV
	 V4QhGHolAEi1+vo1FWeQtU14Mzx+/n30OkPEwU6o+cSU51mFY3VewdCJZoRk0rgP5T+G/
	 QvpyQXMzBgwSd8DsZvYY9NR/2hGgIbXPIGhn01Apk/YB+9/sqtFp/AZrV4Gma+K9C7sUc
	 MG/WDnxoD3sbOWNalkdpD5ovonsMLz2LO6epj9UpnEHXFqZJpxTk6ngKhtdNWc19eRuQq
	 BvpSkFjVSV63iy61M4FNaAneuJ0/RN79mQ2Eia9vszrKlAMa2YbrUMeB38FgHNVONtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=klB6gXUb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgfSHtWP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E383F606A684
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E383F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=klB6gXUb;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgfSHtWP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p3Iw130684
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:18:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=; b=klB6gXUbwjWNCR6P
	vE/5cMKU1G06J3/upaoTUwEfclx5B3IstC28WgH+T9dboySTo9HYKF3PBD2fFBfu
	P+TRrunnUL3Ayg/JrUTmp+9Hc8PkgivdG1i91dQ1suhfeUc/6Xkqea/ELlp0AzF/
	CMQBzBURz5nx3IuxqR74xAoqbxOz03tXZOUzEu6QA1EzOMccd/sjQL6Xjs2IheEF
	SHUn/BE3+Y7ZYBFcuhFk8MRdYYAaOQ2XzHj6usAZfoCGEwxPvjoV+hiZYZfVvUCV
	oQ5UMMo4WEj0eJoU9lfz3Hx7iadmXC379iARyHZubW3WA/SA65wG5w/dGn9XdfQK
	9km+9A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gmj5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:18:13 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1946851cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980692; x=1797585492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=;
        b=QgfSHtWPL90GYlwGLFIE9dQ5wkddNITIehxplOBTBjMOZaItAkqABL6zMQkkTT6ZYt
         ELIHlZ8hqKlQ5Rp0+ZMTc1JprIJZPrLDWtIipW/gw1/7wQdz5KGA6f4OwSI9X/YYXjoL
         +QBS/ETAHg1HEpqTI6ofmBvy+poW13U7IwsPMHLWyqdCZw3abUIk/Quye9lzR0y/Pnf8
         SINq9HJfdHirndbbAaiI9Okne3j+BbcfuTw2DV5/E0MBg5QCC8mHUZM0PkmhMWWi2jYW
         vsNREYIKgS+XadznLE4FWbZzV+ZkzCXU2hUDhwTlFf7YQGu7jDi7eP/PgSLfKSnKUpuA
         6xKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980692; x=1797585492;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQ6ScvpC3IhsZRUTAjGTLS04gXjiBnIpiG4osFEp/qg=;
        b=UK/ZBhMxk6NS8d/Tbser11r07piilY1+96xR1REuixzHu4CsmUuKki+4lQH7B9bj3v
         P9CNgqQMbIc/zK5fmYxX45hysoKVJhEdTqBRYvHO+8kgEyUTuiw33jvZCdohSxoLB68R
         s97HHGo0d3/EJ9VNuC51a7XoRRseAGFaTgbsUrk+MP1wm8WFB2PxeAdpZuzuctj/eSR9
         57up9uSl9wC4s4eCGctvBl+Po2D73fLZSMtAVhl9kyW/2RxtE7MfYtZB8hntYvZsvPSY
         y6bmYNS9WnTNTf395iiGu40YVbuC8AIcLXMpRRsbAoPQFl+8nlH7G1X3Y/VnhMEYFlau
         S2Zw==
X-Forwarded-Encrypted: i=1; AL+hErEvoJz97yix4Y83lMhPoFyii/qeum/ZIupa5iIdbJ0PLDvON3EAzf9Wzcv8FWnl0+oNE9jsEIORp/PK1MY8@vger.kernel.org
X-Gm-Message-State: APuU4Z++erDUik3h4N8SsvV4ymQkXnukUzoPl0xywPdlhGF8a5EBwVgU
	ivjYUR/OFwxGkrTVZ+gK2xn7vELczd85EUn6ChX6ODdcq/samPTQQqRGN7oPrBjl7Wy2Ljf9mXQ
	7aWECmGEiYHIrRVU3NwO2tdStJ9FQqVfqaq4nGTiBAEWiwANHIx8aX3U5/0SGxPA+i/he
X-Gm-Gg: AZFdTZd3dAuO7G9tP3kcdi+DImadEZjObEj5OrjELB7QlyyNhOL5EoMBm/guGaT0C2N
	6Ww8zei0Fx7MwXuSWXb1jYuh7encQQg6wu5hPmNiROcr6rnLwyD2OjrGSRJw2mY5f86yDr3BAb6
	GzYjciHJfPJGNmjwAHLIHVRVJ3txqyhemZoilFEjqwzikFDxaPmWi2ghYHl4KBDX2qR/Lve+xFj
	81jO8YGmXvTeBtEu8vxxe+91jCrKYixuAZj2/z+334jLSFGfxfKQukqfZtJuWZbM/9CIeI2Ihe7
	oR8/jq8WlI0YWusozYotGnL0uR0hL4PmY9qlM0kMNsSPa8PwvMIfYK6rNmLeb/QQq7XN3wx+PSf
	E3t4nXz/X6//MUeaYSAmLsQOD9VIJRz6wnVVRTcMhS5ouMcfdSJksBDMp
X-Received: by 2002:ac8:5693:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e98e68173mr39939381cf.0.1796980692176;
        Fri, 11 Dec 2026 01:18:12 -0800 (PST)
X-Received: by 2002:ac8:5693:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e98e68173mr39939031cf.0.1796980691587;
        Fri, 11 Dec 2026 01:18:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm59603566b.72.2026.12.11.01.18.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:18:10 -0800 (PST)
Message-ID: <3c0d60e0-b604-49fe-80df-d9315f768fb7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:18:08 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX2RgakNtNkaZY
 ZVqiJDQ0UCdF8P90b/p7cVV/GKAj4GK8zes2PjUZwk2sKdZMYbSAeUqS5iS54RI1FU+6dpQnocI
 vDgqxOVucnjIaLIS/gasudGtMeCS2B51UAUQma31A7MyrK+fB83yfU+8g+An1Pp7f78Th0QRC5s
 i09RF9K6D4VtGQV410m3azYURl6zGqF3Gp8H759Wvx5FtFTMl81GUntovFNCLs19sq3YThPnP+O
 6zvGXKMFjPlEE/sov9MtEakBGbdWC0sLcuJf/yFVIk/D3Ww9f02NJ7lt1qW0DKi+oFMhtab8hjU
 XMqv3GoDOW2XB/ZzVUFhwTQrn6IUc8aSPEzjAYzTohPR1TQXn6TN0RVL7RulWKz29MEPfNWlXoK
 5Vz2sibr1E8kX0UuPfms7CVjV8xp2Io66c5D2GE3IzF0CRbVi9jJoGAtnxvabLFZzUw8UYrKycD
 AiRMXwqKAvmBGbrwn4g==
X-Proofpoint-ORIG-GUID: IohNaovKBgcZkClpqeLYpvGPZul0Hnk9
X-Proofpoint-GUID: IohNaovKBgcZkClpqeLYpvGPZul0Hnk9
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bbfd5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=HTkqJST8Z-aRQ7syjMoA:9 a=QEXdDO2ut3YA:10
 a=AYr37p2UDEkA:10 a=dawVfQjAaf238kedN5IG:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX/tTdsDiowOyZ
 C9euV1JqVCSdytEfHRbnaPY4R3E5toGyja/MHvRzMQCXNQM+8OjHOdRagGOZa7aOSxlQIuUNMzW
 W6kHPF6uEieyo7RQ3LysjttNxrjalGw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110036

On 12/11/26 10:02 AM, Luca Weiss wrote:
> Configure the path for the zap shader firmware and enable the GPU.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
