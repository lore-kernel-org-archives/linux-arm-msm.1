Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438398;
	b=lEiu1ocrF2vp0MiurmT5T4kTZHj48QJ5NpliegAacgmC1mSEEBolS4X8aR8Wv3dsQ43v
	 4t+GdL9NozbzoXlvBpP4YimjPLKGQgZNt8B7Ilcl21uTPD6FolHAv1kA/qVkulfXzbqRB
	 3OLqrJgs5RUbVjNOjucZ0edsJxpoFksJtX8ENv122000KUplG5786iVt+GG55BVnDxE3B
	 6KHRWRglfU7PzecwBws97LUwGAFQpPsOXUDP0YYC1wmWlArtXW2yCkGNmbKilN1ue31rX
	 HyDTfXZUiRe6OZ7dhk4sDX3XkqEdBDs+yZqUGOWgIocjMzaSlv6V1d+4lUkZgBhxpxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=;
	b=cGcxx8u56p0VDE6gtOdJIDBw2I5wKmpBHXX3wgJIgeVQ0MRuKrJTCeJuSpn/uk/o8Zjk
	 lFYX0EJ5jMpdFobyhVuIoysF0VKAP0spASkRZY2LHa/tu0DQoazV03/s2Tapuy3/eWufl
	 9/wZd2/7ft3M2lMS+gJC3wa42oOC9/mgpEDA+irGc7HtagI8iCzPP+ohSJN+Zb19AVT+O
	 rJZRV6lLdq/H67W2jmk5B5YIOZX/W8A5bNgjbAkTJtw2M0nqUYLYKPgF+xr5OtjtApdqN
	 GRKJzjBFNWCYIJTLdIxkFUM9E2f3FEmTo17MkiHPc1S5FxuqpQRuCbVlqQ9Ejp+FKQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPNUgaGP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VRCDZEBy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB64D606A32E
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB64D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPNUgaGP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VRCDZEBy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp527660688
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=; b=VPNUgaGPFK3cr3J2
	arveynh/NKGWT1Gd8r/9dXIMaXVaeK7B8uR53VFCoC5c7nNZI4atLalTtI6k+4jb
	XR8EzDXaPpg4q2acFBd3Yrpxe02fGRsHo0ZQF4uS6anz5m1zue6JUs/FqVCmGcaM
	FXvxTHj04FxE9I+YCn1NQvktO/h8wJAvKOO72LItd3huWb+1QNuwfEE1Y3rT3NP3
	DEg1zC8oymOsdV91rL8aXyHagV8/MTCE1etLAvQur5n+PFBxu5XiQUEEmYa8uPkd
	34NCyKtlv8I/Zj+KBbHoiowIZ+ynL5lf5qWVqYKFSpNH82Paift/Nf5TkqNllyrG
	b6T+uQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs3m3m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 16:26:36 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so151800e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797438396; x=1798043196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=;
        b=VRCDZEBycjlK2ymIyQ9qKsTClpy47x9xOvZ7k0dxGL1VbtbYC1kF8aL4fz0f0oLmiT
         MGZPD11bC9O5H9y5YjoVMDLIy9v7s9DgcBu/PrdxR9OPTZvVOe8deTphsFwPpY6gjJf+
         ZoXWDFemt1YJwxsezr7PJ/92UW1mN9Jc15u/hPV7DZfJcgET51WOUUUAD0f+m87QQ+bW
         bHAlSulaWzXNZYZ9BFLcmhpjqUdJXBABnj1Egk3wGj9ZUapSziS5DPGhm7N4vRh9a/2w
         q+ny3CSR4a9iXtrNrkU7xecQEkZ/Qe/sNoNmrbrPBCJquuGPI+Btq7I9xalBXyyD+064
         J8zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438396; x=1798043196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NUEbncVdWriuuUmW9IZjFYGA8r4mVusW1JgkcrcTsg=;
        b=dkzIJ2Y5z2r+AF0xPZLngoU9gFyIJs8qyOG3/S6eMVtWLtYU4Eu6lNiEouxf0Zc495
         d/JH6uk8adwWI70UU27X4DvCI58KHEBULamf8ouVN4JbJX6TUado4DpPv3X4KNORAeza
         Q0NFEx/9tQrAhNHu+44Y/5kuVuHMrfyUXMY749FYq09FxkI+biRQhVmpdsGa/W6HG9oU
         /27KG/lBkmSfz445qEARYz/cieNMlfXwdiLQC+I1om+dJf6RcBongq9PCYRrwbPY5EVV
         mTalS0nbAfZxb/yKOOr4On9UGzH6FrIKWv7UuelefVwZpjfLZFh/9gQb1H+nWDDSyMxc
         V3bQ==
X-Gm-Message-State: AB4q+uHCcjt6kockj/btF65jeyAJNTojjh4/d699c9IxSaBfamAo5+QK
	g+Jx9bdjdbY59FOGBcXRak0eCdyjMNqZN3+goBuID0tfK6JPv4tYwrp8trxVCaTazbgfwlbJHjJ
	r7fGETnBAWbIHreY5spdyOeCymULyYtckuGzW42Z5JyBugfPYryiGZX4FAJISzBYJHzZn
X-Gm-Gg: AZFdTZdCKfBkJaBwhp8B7mwrMrqaj4Hjr72suVvchkb6jRERr2Shk0m0MuTFF5vgLsq
	IsbXQY13r9zVKaZBvvwK85FVdhIHkioO9fjbMN08CvgFjvnRy1rc+nbogtFDbhLKh9V8EqQJMOZ
	R0aqPlvnwH+WCxOVOsL1F+CGg9sHWbUe8PNtedi7actb0/vahMvfdC4Clt2n9v77M5BWfFI5LJL
	wSsUVPZ3ilb4NiJld0d5Qq4peqgl3k2+c7lf/+Q+e0RNRTCkBHizqlNo1GSDdlvEzpXCCmTsPCM
	6/jejlCWObQ13rAG1s/mK+sNoa5otc6KcrrmLFeZHbwFWU9qSzNrbr+nUIUlnA3fQ7BN6IkDcpf
	sqAy2qT98A9uRDL+xsJo0zIQMfSjTQcr/gO8qJZq5uMMU59nMDX0tKAUvlBNYvINxMviNygYeb2
	iEXM80PA==
X-Received: by 2002:a05:6102:a18b:10b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbd020e398mr1537858137.2.1797438396015;
        Wed, 16 Dec 2026 08:26:36 -0800 (PST)
X-Received: by 2002:a05:6102:a18b:10b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dbd020e398mr1537808137.2.1797438395484;
        Wed, 16 Dec 2026 08:26:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm666753a12.23.2026.12.16.08.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:26:33 -0800 (PST)
Message-ID: <4223fab8-13ea-4bfe-8ccd-73dc75b5a4ec@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:26:31 +0100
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
Subject: Re: [PATCH v3 1/2] arm64: dts: qcom: hamoa: add labels to the CPU
 thermal zones
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
 <20261205224621.950012-2-ingo.kubbilun@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205224621.950012-2-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22bbbc cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=8KxdPC1K-hfj7rwQTngA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: x_49U3LF9PlNQKU-NeoszL2gHA64BNek
X-Proofpoint-GUID: x_49U3LF9PlNQKU-NeoszL2gHA64BNek
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX4UxvMZuSNRXn
 ADNzUfx6Nf4mGxgXBwjnkKK9aLHTKEpJ86OIy4Rm8dDYPyvbz7npi3l6pSjxqSeFOJwDlMbYfxT
 b82zNVK4vvqguaY1F3+HLmBH9g+IUvQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX+EsLakjvAsM4
 LeWoHyxklaPo/UUQVwliNTKimxFl+A8zXlSha1NbtjtGkPmPWItisuQctz/vrc6MYJ0q0k2aV7u
 udkp3Ory2Ws/0BH1onZKQD2jM/befOe6uOAr2r4uO1Yfr07YhymoKRjy7TJBFs+WFwW4DFdm9My
 OKHRfTpvO3KiMQgWtOsRLEWWOhR2pEt7mFYnXDJrF6cDVA+G7tX+4StygluQvsawwwdutCHzw6m
 GFfKVD9Cee+BaLTKxGqrq83a07O4sgdjf0JT/Gw+7JuCc/WgGMBF5iWdPl/UBUQ9j0MwzzkIQPN
 8w8Z6MoSMWXJu4/nGTs+7ajlAPD6mXvuWEiCD9dmj5J4LfOMpOt0oBjO/39wShucn0P8Lz/tt4X
 2yaByTMJk4PUBgUqFAYmVjLXHtoZ/qddjyoKX8RVgQA/Si8cB+mJ5gvyIZ/fP7n2QaBT1A1KMry
 hMP07DUN5HaWFe9rz0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

On 12/5/26 11:45 PM, Ingo A. Kubbilun wrote:
> Board device trees that add trip points or cooling maps to the CPU
> thermal zones currently have to reference them by path. Add labels so
> they can be referenced directly.
> 
> An AI coding assistant (Anthropic Claude) drafted this change; I
> reviewed it and checked that all qcom DTBs still build.

This is something that should go under the --- line to not end
up forever in the git log

Konrad
