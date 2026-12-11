Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994333;
	b=Ye4WgDFeuNQz5/Izcy3rlHpekenzqmZ/hCmVZXxpQFQbam6D1N2nrbDO3ff0ZaOnfF3x
	 23ElZBChXsskB7/3uO8zkpl+6HdMavYKs3zZqG908ClY+5kD319WNyVWliQE6cD8JqpRx
	 0yS7nSQ5E4I6CF4PrDvTtDtTrc1dlB5HpUyzTCVuOLteIqC0sH11HO/9XIWAVD1T9fGsf
	 vLpM4xO+6v7oYbYfRaLSYJ+sbxu92MmvdXQpQwR1XcRRxZQcE5nMIaCDf+VSUMR/Az5HC
	 KTXUuDTC+tadasx18X/3Ti8bMrdlVBmQZFr/bijF1cBvZNYjOdeT8eKKRxPgWFFU/NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d6nx41Mfqps10C/TD+x2OlyCZgD6Sz4p1yX1iMNkRCQ=;
	b=hliPZn/+DOSFDU4aBTXWOE/SKTYZreACGxra9EJhleQ4t4hErsooBVAhJBO+fU2VwL6U
	 OH3zdOdMkFmGSuDXLRN7gRQmq86xFFgAeeZTUztRcuE7dFr7BNiwm09m2FpHON4+5DHwK
	 hdKgmhiWoqne8RGSSVzXPUazQo/t+IZPOIvjMSk56A/DREIaLMVjYVfXNauMdYVZqXf5w
	 WoaY56DtUDSoxwpEiGAu5XerfJz2bNtaHJgy7z0kYSBkimMC0xBAtgEpMmyehHdoBmm96
	 kZ1/uvNa47DQKFwAZ5Ueli9geV90PIVYD865EdA+DpyizajWcH7aQFN890TCzvgZAPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZwOTxx5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJxzrdcL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EE4606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11EE4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZwOTxx5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJxzrdcL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGJE3115560
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=d6nx41Mfqps10C/TD+x2OlyC
	ZgD6Sz4p1yX1iMNkRCQ=; b=FZwOTxx5L/AqAaU6+9+05KXvJrybIKgYVzXR3xCz
	otl7kt7YEyPwivFZxfXT9XSB/8N98ToWvLSUMX3A/X0uoMWbjEuRvwlkXMgN5vVY
	kyAl2/skEdqeiQTguQLxSFB7RQ3fqx2pTp1+HU92wXkzFqJa7oRECIqakyJV/cR5
	YUUFn1FzQXK7T/HRL5R4Uq5QbmgoNzM3ImY8mRONttRxlXYlp6RmbV/vJ4tHUD0f
	AWeNjMG7IIxu/TXMb1qfo2UjmIQUSUeDoHVuVxBQ287BfP8QY/rG0eioSzD6u493
	MeJW7AqJTnt1P8Sf3XTole37usG81nKSdZraWY7lcbcAHw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk2vs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:05:31 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso270564241.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994331; x=1797599131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d6nx41Mfqps10C/TD+x2OlyCZgD6Sz4p1yX1iMNkRCQ=;
        b=TJxzrdcLO4PUsNekoQQ75r1wLi6VrwjxdCo0vte9qbJ02UOzeGjeXT4TMphmZ3EjbX
         QtDNDkrnBwhtqb9aU9OKhNHHgg2ZQ+yMeH4cJRIv2sr58/+4s5ym1730UUCxqH/t32CR
         MkluYaW2ITYZxp1R2JVfFZR6o7/VI5iT5+1gXX2b8QzhslfvmDdpRCdXU6O3hHqnNXVy
         T+O+LFYY4lIiOGVgb7GovYLRmsb7nY6Pu8Np+khyhY0Gz+uZ7zjCs5M5tycq+ZhP5fG7
         HVV8T3BTYQ89dt/6UtWFJImyDwL1Pog/vvaK4gqo+WJVybYLemD+UYR4uU1XCqJoWO7j
         xgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994331; x=1797599131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d6nx41Mfqps10C/TD+x2OlyCZgD6Sz4p1yX1iMNkRCQ=;
        b=qObG+8oagBy8GzIkBXhyMMCdJQ12XJTLCwAtubpAmJMdpoXAayQwlkdbHNnM49lYM3
         KkbhfZZJ0ySZ+DYyP+a8Ylv6hNRupkXMU/gP4S+iqBBe05JaU4BJ9Ou+VZwjiqCZmguU
         Ye4cLlWDxuX2WAx9YM6QM68CIIMAcO605o6cnUqVPXA9iXu8ZzmStjkqRzqt0LC/dFyU
         l8POr0exXsbkMbbPMxIU0JvyIuWoRcrippcX/Fnv/dBZekgUU+J3/QO5y1TdSpEvgGFS
         mSHAyTM2hiBzzVtlebu699uUkfR9DPHRtvRhDez0x+7KcCQ3wOw1wS3eX48bnBna5ece
         1TNQ==
X-Forwarded-Encrypted: i=1; AL+hErHFTD7iUpbpN4BTYEQRIk7ThKZvwY6w/XKTGWtsMnOhqpFUOIg9RR5GG/UTR7/jNth5PuBtcuwUEaLFUqdo@vger.kernel.org
X-Gm-Message-State: AB4q+uEN6bzuCF4j8KA8Qm5x5p0u6NUxMtdhdPmP5QUKBa7bA1aM7TY4
	LD3BldxG36+MZgznXADI4gWkAb2UXe0C4H73Gn1FmCkmYI6c2IfVpLunEus+5epkoB/3mMx3/5t
	mj+QCucxixyz4iBesQC8jBora3493ntph1KXQpm6aFkSzQgnG2qObMFy8fGI2v4C6kvK9
X-Gm-Gg: AZFdTZfLSa89IElnLal76Y7jJJvqpcUoA3ukNgu6d+OTA5YSNnm6oJ/heonlb1Dkenk
	BioJhmkQclaw/nO3S60zi0IyJ5Q+6rGF/MpHWbtPkKpcGs14U7uRqB9Wx1oh4SZyr9gTsd62t4X
	X772SfvuHiNc92Jfj8yQiMk2cZzx2OYJuB5wd0RUfYD/MfFhcTXb2bHNCuKlNqg20U/fvL8F4Ru
	Pd8j0gU1tHrMHb6jieIyrI+gTHAfqd5188z3ZTHsUfcwj3RRrPSHVr/bzS3BaBXFOrXLrI3mXH+
	Zvp/sDTkTHeOTu/mTYNnv5Iv1Rjg3CxMxbhDEP4iRBSyLh45NVK1EzxQQ9NbMMqcg3tx4fEBicP
	JhMd/0JKiDuVqEn17zBzNOfBgGIWMb8EYfc0KgBD1jN3TmZiFkg6pCBn1WRK+EizpQfUjG9c63Q
	==
X-Received: by 2002:a05:6102:943:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7db732087e3mr2090303137.14.1796994330651;
        Fri, 11 Dec 2026 05:05:30 -0800 (PST)
X-Received: by 2002:a05:6102:943:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7db732087e3mr2090236137.14.1796994330097;
        Fri, 11 Dec 2026 05:05:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm59564095e9.2.2026.12.11.05.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:29 -0800 (PST)
Date: Fri, 11 Dec 2026 15:05:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
Message-ID: <scgkm32n2lt2ca7w7yq3zkavnwiffsjl4s2cbzqezz3a5upvve@chqwaq2bcxu3>
References: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXwLvYJ4JNQOpJ
 eAEvYGK441HGHovChMRh+plkSjGb309jOpqO5V//usPY6Edd+J9m5zXQxPV6LvF6Ru5TfM5Nivy
 2Su5oEhdmXbW1Ef7ijtbno2MZ1r4yP/NcQewD/X3UlZX+asACJ+KGcEPQu86SibNaSifi7ao9BB
 8Wn30VNh/9TZqhj3iAtWVp/0qNCgUq34LYqPl/xx5/XzD9MjocAn1BXR1lOyYxI1cJmslvo2F9a
 E0EP9bCBB0c/+gtX6pZjYQFt1RQUSgbVIyEEd8v9Js15F23HKTqcLQMN79mqDNOok7umK4Bzy9j
 pSKH2lj7c9RatnKqJ1K3Vw9t61Vnv8Mkyt1xPOAPVx4jBc5KwQjNQ/j16JlZ6ISk8KgdUwn4/NB
 eqGLLhhRonBKHrHmn+3dBUZP9MZHiGjN3qrd6rb9BOpJBVhTeMKv4ClDiLg/1BZynZMHRFvDcq6
 Epah9fuszSxPfOuMMbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX3c9E0Bp+e39r
 /g+Nk2xMjGG7ohAfnd95KBBInJVem8IrPMPMs1Z/TZstw4Yt0RNWLbPM6B1+aCJK497IDaXTUCT
 UX14ywW8Y5NGX9tiquItzTItdZ0JSts=
X-Proofpoint-ORIG-GUID: KlS1uqICQ3CcaJfDbOv_5CRze7JXtAoG
X-Proofpoint-GUID: KlS1uqICQ3CcaJfDbOv_5CRze7JXtAoG
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bf51b cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=rMxW1l5hdUYzPf63uicA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-09 21:14:00, Zijun Hu wrote:
> Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
> slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
> "pcie-m2-e-connector" to support more types of WiFi/BT cards.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
