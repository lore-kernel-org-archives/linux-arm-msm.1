Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826402;
	b=5LAzmwrYKDQWFO4zzCKfsw1aUlx0hffsfYOH9KqDgU6rXRasFU7/tOGIq27h8x+DwR3m
	 9Gi4mT6yBWIlfjD2mNG9T2xuW5sbyp5CtsJvzK5CkIju3YrJhETWjgxV7oHDMICUTkevl
	 uyBnV3sS5t/s0xTESOt5NZpY2YZ52H7sn0cfJFcUIT0QnJUi8qkwrGNU833Rf1NoqH9TN
	 3nrOKa4LekG2aRne3syBsYfsXNR4dFAXZDTo3BUrVtkB2kKuKYcFIDDtFn95K8WCq+vcj
	 CZv38KXB1f1TXQSv88/PhR+tG6BaR2eMC0Qder7/QfcTpjZySzbHCesRnB7li1+GqnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
	b=2Sji4+j3QADQPHi498nVJX+VQV1f5FdROkXHvkaXYoFCXUyYpwkntBI6B06v7sjea6UY
	 PXTkYO1eAS9727+1kwqBSPF9zYGrZ3+IUvwP6T+QWOgQo2U/2I3pwHHqO10QlOk7cQnI3
	 qJuG6UPcIz5Nw4yFLKHxB4rDMkn4S4a9OFdzJCeE9Paw7WLi4fegCL/zdTxR/p2z8nNBX
	 OM6lpjFlsV/WRihnRzgNMetuYWgGscYipNWSR0M6jP64531pv2mKCU8HsgMXqbco9+VEX
	 j3AFnPFGBt3kVLXzOdU+ny+8mX9mxkICNPtDSyFnvyP8aGmX1zvYFs0D3Hs6Epu6buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0DuMebU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Usk375aT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2916A606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2916A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0DuMebU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Usk375aT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASG6n1863736
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=; b=M0DuMebUvP+a6KNe
	mbppXpeYyC5KqR53lH2lJx9nPK0IvX6ZulUvaO7tZkZRmoOZXI++r1WJAaRDu2Ez
	3hrqzeBJkMTChEOEu6SknUisoy3fXvgsCaIjvdRPu604UOAZK3zvXpfEEO6Ugrhb
	Cscqmeu6M6NyyT54Tn/R/yjpBYKnVK4YAPD3MUJfpyO7tlZTpYJEYD/JlN38TJTM
	B8zt6N/u4Jp7ViHz7H2nXgN/6hkqZDTjzsaPUIq+a478qM73Bg4QnT5HziF5wcli
	nzyiqIMfgjJ+s2tyC6F1iqmJvoh3LuI3sgdlVidHhSsStpUbM5WeDPMs9yNh8I11
	aIqTFA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererby65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:26:41 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c97957d83bso28696e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826400; x=1797431200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
        b=Usk375aTZE5ITIPyvlHl7rUBc0eCG0f17wsVqE09HL0DYxpO1dyIrWGZ0jaWfk6G8h
         BnypKZ8AvMcYOmX1AI3OwWiGJ1bcWELOngn18pBA22+fQ1abI8cyuCZIb1/5QhIiawGg
         zf3jspbGN4tjPuKekRsxjYq90LKNs2K5bN95dsrIror6Xuvyp4qpUBg3bv2Mqjj+lV7P
         xBJQk5zwQq26Ywi4sVSMLFB9p7QLVYqTr1jkq7r6En5gOm5CwEJheT53fkPo6VmQvpNj
         8hjAzKYzVka5cHK7xhFW4HFmhv0g+3yETQ4xJCqV0kLWicGNIyMnMRAgwn3sHAO/Gdhf
         GLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826400; x=1797431200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
        b=Y1+DFsICeZUr9M3P6I2D86fT2ZnCX2y2S4vD0YBveTtycAZpG8pmuNjDpKHae6ecXf
         iztqkMJLJbQM2T2RQ2GVkBml+03V1HLQLpjqmBbVUN7sFZ0tqvO26z5DMTa+tUkb9EER
         NCoXt8I36kYAzoxWZVUHaNFdXevF1RfP2AVjJfsWX5h0defwkspsUlDCfvmyWFoW77MQ
         I5EEf0Hsjt9z4hhhIjgLsqzm48YjRN13OOpcopnskkJKjAxpWPOWsrRBSVfxYP6Oa7Cq
         rOo+q4wjxlxW8Q0ZuiEOpJKUafRNwWaoJmyCM6P/SdLdSAYPagQXMaHhvOetzbjACel0
         BFKg==
X-Forwarded-Encrypted: i=1; AL+hErEMr+ADC9Mgqk1FGfyuvQMF8QcZ9YDpdS15O4hmTpWUbjGUIrqckRs602OIxjlp39WnSOCkqyl1WRF9+9/s@vger.kernel.org
X-Gm-Message-State: AB4q+uELa3ZdXYf3UPHQSvBSNw+oDWCceJBr7bg1oLKbdZ7c9QxpSv45
	U0aFeWypXnszDMPebKkhl5HhYtdqGs1p76FuhnaJNi1cTKWHNtbQ1PXkxQUemlT8kSAigCKHZvt
	Co788T0AH5LNn0IXy/JbLgAKxxhTpv+52YkJAg0FPtcGDgHQFQRrOWcWQEXYGNKKjbjJ8
X-Gm-Gg: AZFdTZfaX16i/1O60HO9c6ixZYEyJkWyyK1omhdigZN57AwkUk6MA4OaYqqLHnj4fF3
	jh5bjVt08rLDX0PixXOi+EcBGXRHgo0wUax8SlCsILNBx1lErJy9+XqO79FfvsmIoHMqjgYAx6I
	dUdQvRNKVKca8SuqgTTSxMy0c62yGWxHWbVyjBmWFnACWTf4EgOioAiPknJXWULvYENrJuuWkOu
	JyI9WsDh+vq8h9mn6V+kETJ7+Zjc2LpmB+hNMYo2gMZZsg2OsGg7suJirS100Zr2bnpZ6wazU5u
	EpE2kDz8IetiUKCHfzLe/Vo4hUpBy9/yynXLd7n/cz2rC2rGTgWDdwetvE/0FjffWgViBTkCtUi
	kBAAoH5V1N3q6J0+olbZGGVoFx6CDCFlhqoFmlwNPQf4+NKSW8/uOlBptmKWKADwi3NYaGQ==
X-Received: by 2002:a05:6122:8102:b0:5f0:4838:5646 with SMTP id 71dfb90a1353d-5f056536cc9mr615496e0c.0.1796826400408;
        Wed, 09 Dec 2026 06:26:40 -0800 (PST)
X-Received: by 2002:a05:6122:8102:b0:5f0:4838:5646 with SMTP id 71dfb90a1353d-5f056536cc9mr615463e0c.0.1796826399974;
        Wed, 09 Dec 2026 06:26:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm84656166b.52.2026.12.09.06.26.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:26:39 -0800 (PST)
Message-ID: <266a9793-305b-463d-ab0e-85b3e2386b0d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:26:34 +0100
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
Subject: Re: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: Alex Elder <elder@riscstar.com>, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, p.zabel@pengutronix.de, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, arnd@arndb.de,
        gregkh@linuxfoundation.org
Cc: daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
        lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
        alexandre.torgue@foss.st.com, marex@nabladev.com,
        changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-5-elder@riscstar.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209141839.1235590-5-elder@riscstar.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXxp7wkIrOF7Fz
 sIiJTHbLw+4IEi9eYNGlcVLiFj3ubQVAcFU0ykML2jMrU0w4eolbL0EEttCLIwgViuxdfqKtaxO
 QHgURcwIMCySyDaYZm4ZDST20gFgtze0kUdeQp675Ms4SKIuExvMmM4g6giLAvDnXYCGtGTNVzB
 dJDXv5+ag0qK/QIpj5x54EGb1deapXz/4pZeXv+QOgDrW7kxoTtP7DnWsbUibapdbMu9Q1LvqB5
 wch7atOi7BakyeMen9moQ6aK2eKxV9fKBeB3nAGOp9Lkcm61KJyrz/mrarfK1X4Km4R9ZjLBrRE
 sO8tMfV5LRpRNg6PPOyND1E6ggzgd7kK+apb6msm8V2OgcnoBgxHl52I1papXkp0MObuPfNWnPh
 XCvLZrYD/hfhkasTcwBTW5jCr7JWVofm6by5idFNuOEWsoOEagUgGqy4+vp537e6YL5jDKM+p+I
 KKavuxCdkBOfLB0RCmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX9Jq77G5noKxt
 VAfjIFKoZ4MMcMF4zwPEmwc1uuoOce+wsMf7rJiT6uIaAiT0jQgR2mSwVunBw3d9afz3+zCm7s9
 Y5GgRCB3pnVOX7YG7OjgTzkrnkABhg4=
X-Proofpoint-ORIG-GUID: hT0RrFBilPY6mbdLGkPmoBHblIZmZZaE
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b196521 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ee_2aqc6AAAA:8 a=QLL7eEPBABKIuKF2U1oA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-GUID: hT0RrFBilPY6mbdLGkPmoBHblIZmZZaE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

On 12/9/26 3:18 PM, Alex Elder wrote:
> Add a node for the clock and reset controller found within the
> Toshiba TC9564 SoC.  Also add a node representing the fixed
> rate 25 MHz crystal that supplies the chip.
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
