Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136200;
	b=k7jBbONggVhRxaweJ0hOVCAqr1mmq2y9kvNpvuuCfJd7w28ZRqu5/po6FAj8i+b1KuKs
	 /ZWHckJt3+LtQYPoQcq8uLVkBU9EelRxhF0tG5IqH8oXlYqrDkkBpnnJ9OWHhGfQ4eEBb
	 7EMEHAps31RbSSdMR51ilBAvp2KdQ9CymDB2kXHUeMtoZ78qn/Lw/W3P98AaVZhmzDyGC
	 qit1QROJT9lK4+UZwmpIi4RRiv0CCrv7LtDtjBjiM6XdJr8fXUBnrD99XG6pqpWc/Sipi
	 cfWm6uch2HNcutCr47GtVbU5cjdGbCuowi32bJLpuw5M7QEeavUE99O4Pwg9+qtWC/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=;
	b=4q3Crwnqqq0VL0fb18WcXcDPwyMMI+qNQv4/P843LJA4UhsxdRpZnQeoqNJrE7OmiPHT
	 LAX4RlBb5ABdZQKNURRuAk8032FZYFiojYqNsMC2DJ3N1+4ni0m7AW6YBhYTG9sKoSjOI
	 j6YHRfTwyHf4Phj7A32z8mNZy8/XiWO0MLzEZW3oHWitX5ePJ0SjLTXKxFh/gIKCPkjC/
	 doTPwfwIPa9DxjOuy3RVBGGoLLCSt8bd1De9tubaXZh7msFfXXQbAmiJ56dCLNnnGx9/F
	 e5FNqDNXhr9Jker5TNz4oFJwkUuJ3rADhPQUhaBYQJ9HjtS/QBqiNIFzMfE8W1NEf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQvXiHDY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ex4FdRno;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60BF0606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60BF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQvXiHDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ex4FdRno
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1WuI2072092
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:43:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=; b=CQvXiHDYjr51nfGX
	Yc3RICmRQTkVR+F04dLuV9FPbr0FkoZqLIdrWYTbfhKoxCFIXPWs8DF2HWYe9xcI
	fiTbp490RrCXlK6ijLTtX9yY61v727aEFVNKcsnSoB4QoKDq+eiMMV4tcCAKUy9M
	UbBiISrgXoS6OBi99JBZKZldJPyD4T2l7Wa7v8GxJ5EQf7A3MZ4wewlT5LVuz0eB
	oFjrcygjOJpM2nVrBOdP3MD2UTMTQnSSFZjp+JuJPa5ogYBTf6KvE4a8HRn3jUwY
	dv8cX9mghSCmh8usow3RQrh8jYEq9Dfy1lYMIbpxpr7Q1Y0yRo4u1jlSoTDN92A+
	hqdWDw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhwvh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:43:19 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5eab0ea26afso492277e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136199; x=1796740999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=;
        b=ex4FdRnocqlLyXlfsmjqIErQGd3swzoc3uvva2zVHTj8wTsJjC1TI5Zgh4tXYB9YpV
         HMvy4nFmZRhh2/NXpGS4MA7IgBsggCPvhh73/aOY5yqoXoLHl1ZIeUMdNXZbv5cpyE1v
         0pOc4SKmEeHKlcetkqoSJ6+atpllsYmfpdZBxOuEx986TwxYqDVRl8EaEFPBa2huiGTS
         taf54xfqVGMf/doglYMAxq03cJMJLWdKb0GeenznHggmu2BKJV1o7RlBKMYHoOxRmuMv
         rBEz5CNXMPl4schSWrI9aVtzThFrUQMF/Cu8AOXl6OGRFn9W8p79ZRknazrY4RB2ilVT
         K/bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136199; x=1796740999;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+RCs+NLhVZHiQdP3xPp2BIySCZmKLciOkesmolsUxA=;
        b=M+D/PFlJxBnmygjPSwC7UJF2I3UoSx/tnfw8itbqCGXxM6ks3+YsZlKJOXbsjoITPo
         RWI9zWydsF0EmfmV3x79V2y8HfGjpQkYZ1WczGp7N0zQYjSX3/lc85u25gmwTILZtYPB
         hWAykRyKl9gaz+m/YUISbjEmBh7W4FqbOJ+f+kB4S6VZklA0UlIkY15pLrZ22oPTRz0u
         jFJlCEXCGKoxaf/zvXiX6LyL0sppfCC2subPoN6ixOrtw6gveOaOw5a7msEpwAkiJwSX
         JG8ZJsXFcUpAq+PyiXsA2u8oaHSdroRm1QUZPC0pTpy0AY9hIh7L3JMeOziM/F3x3Ms3
         Uwzg==
X-Gm-Message-State: APuU4Z+DyAZ45OJpg7AlAkf90mysFL26yuGFuVdwhnOWgeeM+XQIzWNn
	uaJaX7kre0IIjkzu6I/XLl5Q9lz1UmKn+3485r04cb/ppG7+qhLALzUpO+3zzerp+ajG33npSNN
	kjXgAaCvmcA5FIhGUhnCKborvF1XiI6PFeXoY8iMhYRuucBSsN4mw0L+0Ih9cVJve5puQ
X-Gm-Gg: AZFdTZfzbXiALe0UEHBtcFLN6qGx4LI302k1v9oWIYtEL5QOrBrcBIsuqdbau7ciY6o
	+Fuhd0cnI0uCD4Iy6ozRzNUM6RhEuQXntWeY2xYrz8I2WKZdNAyyq6jasUZieIhgfqOW6Pdp/Lj
	aFB0cwVR0xjAqhKRicjwYDLE9fBRL2FGbthPtDDgsaCeufEk30SlE70k5sZztAildFA8c8zPQnE
	7/Hce3IgLrguM6I/XkBp3gHLOd2zg/5l9MzYz02et6yjy2RYQH7+OVksY2yhj4i+M0y2Fa3S81O
	Hxyq1uIPEeqBFk59UJYJMSCbU/pBpG7uPH8MWstWxxcWtn8DHF1iXktIokTR9zNRQbHvoKZWXd/
	lNkrJrRKO5iLPeMsfLWL2PJHI0jpw5I3uPNPTUBODgg6ETAdm5jL9Q2awuoDBC2M+/ohuVQ==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr23964110e0c.0.1796136198710;
        Tue, 01 Dec 2026 06:43:18 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr23964072e0c.0.1796136198222;
        Tue, 01 Dec 2026 06:43:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba3710601esm15296537a12.27.2026.12.01.06.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:17 -0800 (PST)
Message-ID: <1ff38370-6788-4c53-aab5-2fbc158b5dfa@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:14 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: qcom: x1-asus-zenbook-a14: Add the
 DisplayPort audio links
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-3-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-3-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wcml3H6QZxewjVbmf6XSHyS_g1hSZSPP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX1mnpO2EQAe0R
 E/PJFA8XRbWUNFv/cOomiJokE4zoM6e6GRV7/0iAGjRMcVXW/wrOlVTB7NENQkf1iQWxv1GUTMC
 MZN9ItSMjfR7GOGH4Rg7/8apKfsfgNP/n3oTcka4iseaLoNR+Ym2iwJHkc6nnL3Zg5XJ+nggrFC
 OBW52PvZOR3bhPb84m12N8Lie+E5dFqSgjIIti9KFBlLActDH7MwfmzTb38YDKgXIUetsgja2xg
 cxRVdzpxrOZA50Xw7gYLv/FW+kJ6V5ScXNCAAukKCmGQbGAC2e6o7RzlkszwKmFtrX05JxJKrlL
 XI3X0F6jBVySb5V5qShISIx/S8QZBWPc9GP/nb4SPaq4hn/vVbt4t/aE/A4UDZMDq1Bd9BWTjQS
 GN7xD/TEdWaZ+RFXRSJsM5pk9BKIVzagqINLoMu3c6jHlGeixjWn7w6Y/7jkc3Z7dcdur3SpAbd
 5yQCf+v5fnISrHEL5Gw==
X-Proofpoint-ORIG-GUID: wcml3H6QZxewjVbmf6XSHyS_g1hSZSPP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX1/MOEWUBkWL5
 pFswa2mUPhj0oz59BlcVilCfQULKdMPolcnFTctqOByfTIh9nLxvz6CXZ562uMvEzWzTPU0DKtf
 IEdoiHKqZtAQ587zoCD7EYHtiCnvBsk=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0edd07 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Z7ZON4zMt815LeeLx4QA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The Zenbook A14 enables all three DisplayPort controllers, for its two
> USB-C ports and for the HDMI port behind the PS185HDM bridge, but its
> sound card has no link to them, so a monitor gets no sound. Add a
> playback link from each controller to the audio DSP, as the ThinkPad
> T14s's tree does. The laptop's topology in linux-firmware,
> X1E80100-ASUS-Zenbook-A14-tplg.bin, is built from the T14s's and has
> the DisplayPort graphs.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
