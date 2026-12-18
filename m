Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587900;
	b=o6msYK0CFI8vjvVOO1zVs163hApLDoL10fZomxXqBxdmFrKza5yOg62T24jyfGzpSJ0V
	 J0pAEcboO+K7c+HgQikWS304BhcYtYTdwlec51SZfJeRIjm6g49QJLvkmCnd7ApK/RFa/
	 ZzLFXNkVFFUlok4CU9qwEC0fOjKZBp3RIttWtSp3XVMRU/1WtV8+0cE+pshXZU2OkNrLF
	 0p6AGb0/h8Z1JwfqB4my5t9sIMHe8jF2+O88b3UEIOex0RJJIQr55IJdsroYahCrDg69G
	 dI0XUPhTNQk5TyuSnTdLE0dyjsH8R9S0sIftK1y3UEGsb0qU5AAKRMhN9JXsR9XkWtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
	b=UyTdYL3b2193Ck9nmGDjmcEqmZQ6nvr/d/oR+EkthWDSjAPBQ+CepBoQAbY3ov8ILcTh
	 q5oNpMQsn1xWT51UK1k25Wy2LH2kvlnerFPhv5rMxlStgxVEe+JENq1KIJDaxpm5HGNDG
	 wsQ0COI1zx32BZguSnDA8QmYK5vLRjszJHCrew7wWbAEEwB+CVihmiCqKbwvrgeCwM4N9
	 X+9GGbbF4uv5hmmNzX/V0Lk5Mo/zTM06HqwzDhLSA2gS1r+hIxr9mqEXx2TA0ZKqXp+v1
	 fhld81lvLCFb8KFt3dt5eJi/nheAQx/JhzLsNC1Q92yAsdacvJ+9DBOdufUPaGWDQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96B0606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96B0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDDQ2853080
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=; b=L3JdlklZx8/0aLb1
	H2qgebgoZyP65b6yenspKJBXCu7Z+c8UvWl2wWRTtgpNGIv566f+JaTt5+vQD05m
	Ttl7bXhhXMr86wf+Ayvtidr5rMpuhf85mW3LgzdQRCOBoCrTycrvFPFSJmTHxnwn
	CQhwU4skQ+/ay9pV3uQqn3toSAQfvqVhvpmxl0cdaU1/ik2HGa2D8O6V45EO9GJ5
	HJsI1kNuwo9Ezl4Kj2lRSzSv/JDuX0aMXOzrx6IZn8Ic+ajK4PZL8DdsMZaFcS5B
	vTX4FtS6TPKo3EDGKYcdJ9O5OkRmPa+tXXdfuvFrCmPwtBRyXfto99VDbPp21yPz
	LQeFrw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8ugt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:18 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9243e09e167so4984746d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587897; x=1798192697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=JKlHFSmbbVSox3E/yPXeFxFVGvg0Ykk5qQegC5jLYYWZIdP7UhKAekWyugPS6n/IXb
         jONxzleoEK410LPNLzTg7oGH335kvOtZalg2TZeWm014Tga1hOFwGHZl1m8j+uvjLYZE
         q39JkSQOQDAkwZwfJB32tFi89zRixYsEUskHc8qLm2UMggzP/fxKhYi+0dL3ntvd1Yji
         PUKAlmTJfcgLZFblft7571gcLvPE8kKB+dRJkwdlJKeGE3UMXOsL9u0a+8O8o4Pcs3Xn
         sVU+nUF5And02uO5kvTVZeK9IgkfJnz5JN8kUUPnW5NwnAYKmtQsvJ9JC3aWS9VvJh8W
         JbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587897; x=1798192697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=Nas8JdQl/kbXcXvCdoqYh2d6VahAlZ57YWOq3U6AySUSE5d7QkvilQRHgIHjN1Iym0
         Jb2IrM3W2r/iMACjrDB3nlM8Qv3Tb2iNrqtsmrpvTNMknH7bQuodiJa4LiDix+F2uqWG
         YBQPNnjjRLMvB8j8wKGRqKeeZVzpocvtC4zMA4kEZZTxm3UIRX029TX0maSEAbR1MGyC
         GIPUFJxl06N2XHiOw/wT+7kthPYq937KMA8cDU7rX4A3RMMEfSglo5weFNRHpJiucDuY
         FapnnTAjVFP5tSTVHNR+UuXl4nuB/L8DLEvjq0w+EQC33zykZJ1egFl+rDqDQZstfY+A
         +0Nw==
X-Gm-Message-State: AB4q+uE68ZOsmmHZz+8Q8jrgfotN2FrK6QFtkvK3RzxXZKZEaTEr7pEH
	4bCFJB3U1P5Bl7LdVs5pMOju7JXWo4157T0EDLyncuvKzZX8r8xoG948o5ueDMUVRB+VC6uNw1n
	JHqr21KhMd+gqVFyf3g7Tyt3rBgWVPvHbTSU8tkNeisWXOiy5eQeNO7dHE5xwkUZrFfph
X-Gm-Gg: AZFdTZe1vj0h3bClv7BL1uo5OMcgFog+of7n4Qspzhkqh1cfAcrdu+cq//YLyC4Q5ke
	XU+T15zKw0tCNzE+54893t44V7CNz8X9ZAqPxBv5sGaEK8H1QoS/mvrz9scpsCcnVT/OqkXYrOG
	UXCYhBwsKFafouRxa/AI81TGiBlK+Wd7HxWZuheT2xgYr5RVg90uTZk4GWAu5QmckFpkItLTkS9
	ablZoKKbTy7Ob9VgYACTqkW9zm9FTiUX9IlHDoL4uWzJ1azcq5kd5lRfs+Sh40gzL31pwBPHYg+
	ABVGbM9dbFuU7/Dbcrv2NB7A/TaDaCzocJdS//MU8rIprk+wtCbWvGiCtq5j7JdApO9bFATpu7/
	fL8w6dnzIraNydc2O/cSWLQfjn+aaY5JYGXDfl+63Y5HkBMoO2nX2Ys3nWgRAHs86rAtFQgvQzH
	nDQiFGAA==
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710884885a.4.1797587896889;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710882385a.4.1797587896398;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3789796a12.31.2026.12.18.01.58.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:14 -0800 (PST)
Message-ID: <b2225d02-e976-4584-93ee-cc30ea2efb41@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:58:12 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: shikra: Trigger the uart2 wakeup
 IRQ on a falling edge
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: edAbDabLcL1EYG3OxJuNsZNGvGkVw4Fn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX7RtHQipwvXBo
 joVphhAwNTs8vsZInZUDAiuUV8p36/x9GSw15Q1d1tBPO5JSmUm9xmpc+Z7ipyaGjXK94JEWUJN
 bco+w3v+ZyrJWOls2RecoIdNM4M1XD4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX44qG1iYOQzs8
 hXE1gk6q9jEbcgzdzUIZ2qZ6YT09OdjKwJ6Bx1NIIdg91TYleP9rzxEy3iqcAiuSyAOM7KkPBPK
 caUUIW4XM/vW6sPODEBSR2gKZe3U2TJnodbGNjrPrAo6eqjDwvFJIh06yzknOfKj6zNUJHKYyP3
 8Q8uHJdvGMWsCADc3fbJIOF/G5BL+3pDh3dqDSd/dQ7CyIXeeHcqkZUVetEli/5epsCMo0GVsSQ
 43kDhmdF/WxmnlpyXeCguh3eNPcDy1BXNCXupI/7brWi57X9J7XaWt6fEx1i19FodlrDwj8Badm
 L7IBEZuwp/lQD1VvwkoBScD8RU/65Ai0IDbSYCOXU92dV3TiNMSWOfdtx71AAQ+OExm7GS3vNEG
 7j7q9rydIYxXrqoc5HoSLHCtNnU34YV66vJu1txb6/Rge9Xk1Pi1dP0YqsW9IQeR8wMg3BNXubd
 ujsIIwKHtMu5k1lS+Kw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2503ba cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=oDBlyXLoEaYTYYZA4G0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: edAbDabLcL1EYG3OxJuNsZNGvGkVw4Fn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> The uart2 wakeup IRQ is level high, but RX idles high, so the IRQ would
> fire continuously whenever it is enabled, waking the port as soon as it
> is runtime suspended.
> 
> Trigger it on the falling edge of the start bit, like all other Qualcomm
> platforms using the GENI UART wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
