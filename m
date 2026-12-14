Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244143;
	b=yJmbQUBbrZGEOaNf/Vwx5WUIOsZGmQpb9MulX3N/ZFDzMFohRD0AlKioOI+LgLQ23stW
	 m7YdUaVjR1Y3SPpe/MS4ub4heSz6Q/IsW61qWHVw/jlid4vBNRccUnCuh4rsRV3TXD8aL
	 gTLJTyKCAwmN0txZOr8lDDhJV/NRepWwlbFpNZHlUz97kky0HJnTCGOBHf23hmRiPUE0s
	 iRktyUCHV7uYg/vDhCzuE2gG8/8Rgduc6CsxcngabctO4tvKahOo/cb0Gz+Tc6yKhQdKt
	 biGCpOwLsFsuYcl5FmLKY3jFJnUvhm5NGOgKRx4bG7HbEh2Ob+oov/audYIflpbYuuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244143;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=;
	b=iQskMrvVocS0D4TCh5ldmiRlwU+rbvTmIGEdxj8OeSMJNy9ahXKu0JUvfK8IXUrPjFr+
	 z3nGhnFSjx5jrPSrcflM3x9Ug2N5Z1eZcxyud2iCGUGJ2iNYtIVqDGdatje8YswW9X23e
	 oCqbb6QpxbttRgVbwzslXoAdgI+6Ovq4NSZJdbU0eJQsZZ4N0snWTLE7c63F6tLPta958
	 XDcAAdgwze6uJz6boXsfiwN5Ms/mta1QVVIZA8rZyWtyBSAMNPKsul/DgG/Oz7/mZ70PM
	 v1PBKXE8YtHaUtoXoovJFrcPaiW0u2SLIlk3kajX7x1cCcLVnhPD/h+rTY8KOaMaywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyzjuD7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9XpYGAE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2218606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2218606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CyzjuD7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S9XpYGAE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8Q5mA410003
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:29:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=; b=CyzjuD7q797DkPyy
	UE+75p+E8ypqwwsNR1jI0F6XClIiWa/9l0bEK0x7JFGPYz/U03u8g+7hRYZm96Tr
	jyx+SYZBEFM4umIq8WqzkRfChEdKDX4nHPrKd73jB3H8K2bazPlpEmmWp8j4UIAg
	KdbmLN8SNtBiH5j4cmAMKn+lsLLPpjhFSXBw6eGWSlQb56r8L/yZ++ZEyFArdSOJ
	Ze4nvBlzwGrrdrhlulKHvV96oKE5WoaGqrZZ3KWP8Y/+wLVEhJmMYgcO8blLx0aW
	APldmpauhw7wHIjAWlAADox/J70tf3H6OSGIg0ga0TiRj06QRRVo6VghzomXI9I0
	F0zMlA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpget3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:29:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so10689071cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244140; x=1797848940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=;
        b=S9XpYGAEw21/T5e7dHfFU6BT4ZrCu3u6YfffkFBT1xREF//zBB+jcut8KZsRFAKYEU
         eQlYeb/4Uj6AHxOr+FQwfmSrPBavMx2spj68l5iheXQbMZEyZYzfUZXv0Dok3gLrRiZT
         3TYFDUTygbOgoaWLM3kPpb54UFQPH6zjd2gJu69dz3/z1RT43nURc958Y8nb7wDz7Nt/
         DHaychatC6rt9YaPlRSDlw+OrkLGcNcKWZH2CR2dG8Mj3CUzk13qk8qPFEZO1DMJIZyw
         whXEcJGMgEZtwU+zsgzRh2DVgZs2+QgN29YBori6m3PDAV/lG2PtOQI8aVh+O9qhA8rU
         w3bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244140; x=1797848940;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ImtnYU+BTHvfp8wsepsQ9J/tH/I4s90rmjJFn60NnM=;
        b=toZo2vBv8N+ihS+0t2DxmCCWh22uI3V7Auz6bl1dMbitSjy3lRKSloFEg757SZA+Nn
         sr5JYxe/45RIOwFbD9mrxNSLrmlHs+yPlEqhPOorXxqnwK+vWuyKX2Zr56oLip4Zed5C
         XSZGhmbuHRxORkOMCVCwtkJcasGeodBpHaHCZ4feFA5/Xc0WMb/1+lY8k81+NDC47+c2
         po3v1ICnerlxeg1IdjJC8cfbruZtQXAcDVnNxCLj8Z3+rvUwqeeMOUksBkiAf5I5cG9C
         8fGW4hYhlMeZLCKqc6SGtekhFcrQUn20ChJB7cz2Y1LtR14FlTQnvTPzLGLuJn/lQ5CJ
         KBfw==
X-Forwarded-Encrypted: i=1; AL+hErHzXgmarzvnrJy9nQx/e42vOcqo7ziJLMMxGlscjUH1HNszrrrT+BdGV9pX5pd+sSfDIsncAZUcrAUvT2r2@vger.kernel.org
X-Gm-Message-State: APuU4Z/n3tA+xvzR7IkL2s2vSEsviv13Q0JQyg9FgU8p7DWZ5gANZB8G
	uIHpYS7Vu3TkPEtowFdppOXM4/Sn3zEHgw7Jlje+Z5c+vO94kigW8EJ6ovJotaEN474bq4isr/U
	aC1/mWM+guuQSn2FDlSIluAuZ7JuIDotjiXROumTtpQTjaiVPcfqefvl9f13qBNfVA/20
X-Gm-Gg: AZFdTZe65P4cj2M7kZmyQuyvSU/ARN+VbaJryjmBWXRiGj22zvG7+TWPj9Kmm5wkzX5
	3uA9rG2UBaiRtQ3ypk0FCGMe9MxibyCKXJZcn2Qn7nQakoaE6+A02KvgOXF4bme/uCn1aqtcBV3
	G00gIc0rX0c/aJ9H00tCLnSQ9jssfoV4Gr0Yf7p6eR4Si8U7VoPy5W5qACfDzyRfFURBqyj7mD2
	SWW+0SCR9q8QnAvSpMykL278A62h1bNi5xblZNd92sYuMqO/1ZrZLXGqUC9j2JaUHrM86PmGCQH
	xWiVOVqvA6u7cVt8MXm+z0WmiOZpaTJrXwtRRdr2SfzjGQ6MYwuSxveKswnYvkVHm8gC9P6WVl5
	v3rn3CMp4tVzCHlQNpyK+ZRgoixnV7knTo6Yco3CjOooAMmh/a3f1YfwzpzKYWKtHC95caX0=
X-Received: by 2002:a05:622a:4406:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55ea6a765bemr133689321cf.1.1797244140087;
        Mon, 14 Dec 2026 02:29:00 -0800 (PST)
X-Received: by 2002:a05:622a:4406:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55ea6a765bemr133689101cf.1.1797244139626;
        Mon, 14 Dec 2026 02:28:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681515sm162384266b.10.2026.12.14.02.28.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:28:58 -0800 (PST)
Message-ID: <5598a9d1-557a-47cc-a984-2dab188e29d1@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:28:56 +0100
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
Subject: Re: [PATCH v2 3/4] arm64: dts: qcom: Add Razer Edge 5G
To: me@fromdisposition.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-razer-edge-v2-0-f45990f9d4f9@fromdisposition.org>
 <20261207-razer-edge-v2-3-f45990f9d4f9@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-razer-edge-v2-3-f45990f9d4f9@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX4pFSWCP78uW3
 WUmJRrM/Q/l9t6YYsIQvWB5eVwh5j7fNUECsae6jZ3tXUDnTjaVL3OGMAKvgN4eSOM7ypHFUkFS
 /j7Ri7VzT+yIgAm00jQtttizBBFdVR5ta/QWUYlxztEbac8G5R/5Vc6epSbWHdc54dcqRkU/7KW
 x63X+mtIA2CXXb2V+7WZY0PmtGtgAVcLsS1oXIGbaxAy/TNW329h1ywAwIPnC5a++5uBCLlAqRU
 L5Xc2DznjXhugsI9I+P3zRDfUT3wMv0GQL38JHKZ+TtTEfYki6co2tK/oFkpilOlteydumH7wQE
 WT53x1Dy40U3GrEQl7efm+XcQSrGuRVB5XzjSuNIqo9jWKYPp23RO1Mwo8B7irLf2a4MLqfRfKR
 g72DXfDBRHBP1F7YENUv79mPnL/ueywt7KjDFxlJPY9XaYh5yjUXJh8O5f/wlq0kXTJPQkeXirg
 i0MdcwZeyjeFddLiikw==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fc4ed cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Tt5JBQAfAAAA:8 a=EUspDBNiAAAA:8 a=nJGDQiZmoGDYGG0cc0EA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-ORIG-GUID: dCmEsX8sOHwFeRsDIbGlOOoDOGAKtScK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX7Ms2vTokBoUd
 E+SA1pwkskPX85L/QGNTB8ZNbTMnAI8f2toWOWTqaCRkCDJ0lY5L39gIKYQWTBxWxNj07m7kinF
 prdCn8GXEmi9jrxaWFHhpcR5qsEQM/Q=
X-Proofpoint-GUID: dCmEsX8sOHwFeRsDIbGlOOoDOGAKtScK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

On 12/8/26 12:34 AM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>

[...]


> +/ {
> +	chassis-type = "handset";

"handheld"?

otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
