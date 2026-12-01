Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136214;
	b=xzxt1J8RvqHfA4/0JTwGbqtEPrDhpM8A3YyjBQ2rjds16YYGlGcrH+PctnAgKmPao77t
	 k7hNlcGJAoXFDpMmOA12+dHgzuUgSV51SWn1Gin8+C9mRibAhhHN4Rmhau3Aby3fyxlLw
	 eyLgC+TEoUX90Fv74rNQSjBg/H3DJGKqm9Wmq/s3yVMuOKysmwhhOMGzZpFsl0R45l30H
	 OtOHok8oZ1xxM0vR0AVc7HpUoRhTkvyF3wWXFw+70vsbiE6cLjs+D51hvjQ8ib0fklZq3
	 tf/GmBj+879VrTcx0PbcKnyzoHjqeCR38LiN0cLIB7r3+27tga/8ks+a+/8fQUloYQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=;
	b=DUd241bXKllDZ6puKIhiug9hS+Tt9fMWeJdlt/gzTiV4zapWQPv6IeKaChtA3ftgHDrw
	 6+E/GYxQH1N2rtk8w42pUEqEXtYw13/yrZ1yNZfcufmASM53mJcj4tnpIJ38IqvNZS8yy
	 WJZ0fu2EvHNpdRmJV1Y4zzND5jzmPlws7JNWI7c6AMfoeFM+LKzzsGXHsJpxKG9VcsgMA
	 8Cb7QeAoXRm/IHy88OQjv3k61smYv8F38fuB7S9vrqlLoP2zwe0NL2H4rLTDVHk1k2R6a
	 C1+RKQTYhs3VmWo49KZZU/4P1n/Mr/6s7YXtintmyePvKjR8cWnaEqSr8Tv59PmiCyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdvHPF6v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUuIdY9G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176DC606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdvHPF6v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUuIdY9G
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1bvt1172512
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:43:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=; b=YdvHPF6v0kDMote3
	qkqZA+Vaf+aaEmTpPQyQ6nFYbApiquXZBEwxQHcNshJ6ctAkoa1kdg5cc//1AETY
	neDrUtJxbk+SVR37Um4KpFPajmgA2RissyNliIcvA/xZy01vLZQlVPoASpyFYdGH
	0o2wlpadi8SJeJ+PSvRVZ8F06SEJ1tsiP01+DmpG+cqiHSnWmwUrfm50u3hcSRWc
	6wP0XdbQzcFh3WpEttsCABUOI7Pax8YT6RCkb4zK6C7GgRqPbMiNDqG8A1sgvAKZ
	RnG2rlhwKcfa2/bSlaYfF70JSAJe4znkUVonERmheElauDlIxgPBpeGo9+moXQPI
	WElGSA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2gq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:43:33 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso440700137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136212; x=1796741012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=;
        b=NUuIdY9GnwS1IOHmDkOLtGwMikJWb6WvQvKQerDW1ILaXJdmjPlRYYqZpOyLDfHiNF
         fI4+sOKGCWlRokEp3bqUjgskokKHlVuqx5YYjRE9B5Dp3olA1mMudkWxMyutuvjzfIt6
         s+gllsyvMUseItdw3EKWA8mSnYWI3I80kA1W9OMzqQSLRCRMhicxL0Y0b5BuGlT0dpFP
         xYLEaVHHCnDMQQjTG2rAtxtQvQMuHGeFEzwEdaug5xPo19HYqtx5HXo9NgWmAgiMbfI+
         QoiC30mn4eLECrXNdFIsOGSqgrKIs9hXDFfxqN8inGmM/k29Id3v451Q576DaeDqfc+A
         NLOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136212; x=1796741012;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFsJ3GFciWRE3s5LWJU6kYSDoEeakUDIyrjOtkje5Rk=;
        b=0tJ1oPpdo3Kr7XEbl60vZ1R+GTXEgpNFXlmY4aQWicRb6yX5sRi4PaSOkddPxRQNDv
         sd7OQqAASWJ9UH5zHupkBPTC4nEEeBia0HkY8lZMXe/97vB1fRC+EUjw4wzkMpXfpZ2A
         UjoQpqGPH31CCyNkAZb8z0D9u1Z3Dex/q1JOOM7OwLmnqm48+yoGZ+zXjyR8LWxJqwuh
         u6Rbw8v0F2fuk2Qt7ckplOvUUzqpqnBMQ+uechkLNkfE1P2/RIRoHu6UQuot8OZgwwbH
         DklyOPM0b5k9nj2VpagpvPwNpA9f7KM/VTBTm5XblrrOdgciYf4XmgOxiA9lfMCs99mp
         nZGA==
X-Gm-Message-State: APuU4Z/GTUjoe/XwzyO/N94kyYTGG/OaPND1QjOaU/O/Kzca558dVMDB
	bCmpZ1FaN4vr4QEDZ8RaVnZsUwqkAuFqu5OUnAQ9Qgd014qNt4ZlZUHCLQOuMzCwT/0AHgc4Qgm
	3EOu4w4WskawCVNhQ8RwMdPHmFveO3gtidQMgViLYVIILku5SPw3ost6KcFxpFqnVYnHF8t/AU2
	I2
X-Gm-Gg: AZFdTZebAiRcqOlUZDvHFF2XBBckDYwKBAG6eD0jAx6FpSwgqu3B4XUIkXEUqfYu+H3
	Qz+o1K4gJUCnmfifpceF3x5xaKlpC3fGMrvRV8HLB/5NmBuskY/DX75qt5hTI2eo+rAUJeRy1qI
	bCKjYgidKYuAEKLa+Y3AU1fLN6fZtr5II7Z2eo8uz+K8iEn2FOXBXFRQoHZ/MXQqIzCZhW8VCC0
	ITKZ9zFZnqPta1C9gk4IdstJeRUY4mrt+BVr6lyx3uTj9Fzp6p+Pj8/rRG3hPbDeFY4sd2xQTYe
	lNcORIahn16hDu66O959f5pXrwglki+DTK2IWDKfZcQ/JfaYDDEta1xtenriFZWbt6oc8R8UUqg
	0WwsqTqGnjsQpHXo5Qnh7vzDOPMINmqR+Q/gA/oJwLNRZ5xhQlxbq5r33dxLoRi7A3EzKTA==
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr26871780e0c.2.1796136212429;
        Tue, 01 Dec 2026 06:43:32 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr26871730e0c.2.1796136211929;
        Tue, 01 Dec 2026 06:43:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1249515366b.67.2026.12.01.06.43.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:31 -0800 (PST)
Message-ID: <05a05a89-64d4-42b8-bfa7-d0e98730f20a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:29 +0100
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
Subject: Re: [PATCH 4/4] arm64: dts: qcom: x1e80100-romulus: Add the
 DisplayPort audio links
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-4-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-4-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXyiUfXM4lPPZl
 HiyutX5pPx2iHHblR7XkxFkROzYAy6O6oforqq5geLpn273H2Z/RLkbTz0dSMqUtnWB8e21enrt
 ipvJy4E9gq4+n2GDra/H3pAaHMfXGDMT1pIeNCToQ9zsCS3hypokoaKvJJJ0vT9fcdxKezPH62h
 393clZauE+s1B8evdXOJ8phWpU1OvZ1bJeJ0L4INxOMQ2BsYhFJSu+qiETP98NFbv5SeAHun3vu
 ZWlLVVRHp+ouDj6TQnhaus3vvML8dYSNljnECI+A4ZIOh4VtV5bBRt75ki10qDkeQsa8AHeBwpC
 28q3y2SKlxIGkkeU3I8aiKnai0xgfL0Xilu4HRc1r46XFqWvV0KoLV/hz1c1W1ibpRys7G39AJv
 Xoaz+K+zmYEE/Yod87dW11XGNm4AJ2NeQ6W+2hqKK/ruO4XzzKmKIFcgt56W16m5J5/kRc9vsor
 S2RxJh5Poj5my2FswAg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX1LV1UzpTWqxy
 dhGyYOz7276bcIZIfKjUXNIS5E8H/rNqDwJRbs4uGd6EqhYxysgTO5biX99v/TyhF7dc0SkMbNg
 TyV3unXEm5S3CxkFBe2l0UQggXybwdE=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0edd15 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=TZQb4TzLhJ-SbijLUaYA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: -vjFNsr5IuXbQ1QRnAop4Nk6j9gGedhd
X-Proofpoint-GUID: -vjFNsr5IuXbQ1QRnAop4Nk6j9gGedhd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The Surface Laptop 7 enables the DisplayPort controllers behind its two
> USB-C ports, but its sound card has no link to them, so a monitor gets
> no sound. Add a playback link from each controller to the audio DSP,
> as the ThinkPad T14s's tree does. The laptop's topology in
> linux-firmware, X1E80100-Romulus-tplg.bin, is built from the T14s's
> and has the DisplayPort graphs.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
