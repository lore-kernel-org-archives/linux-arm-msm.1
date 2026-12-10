Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913134;
	b=TjqeZTeEEpwp+0a/i660IBYIFkLiEI0WwC8QbtZQGiFI3308tfyCNC0zou8o5FZsDdXC
	 DktyWpKQw4uqefPE/6zmX6NRlYfz2Whjxfk8vjR2hA07SIePgLAvXV8PIfK3ii2smJOsX
	 Lr+o/mUFFarbkxjikwBkuVyfNR7Jv3m5pVXH01nyYOpUvIFwuti4MF+zm0Ri2WJE5bCnq
	 kQk0cfMj3ZALt9chD8VSE/+rN/Mzpc0TfGkNWLds2OZhGsvojEo/Wm7J69nP86oprWM5k
	 Cce8ZLvGBK3AdqkC7hayz7EvmejhV+H/e8IGA0YqxsSTUN74x/HwFLbVITqjN+pVMQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
	b=wuavYHusgsg3d+o9bq8PMMqq2UxA+h88hLhK1DT+LyjCQ21zBHas5sxa3Takvt2BazMh
	 dqG9JOljrpTTRuEO/Zrs1r3LzjGfuhFRTa7MI5FKl0sbAtjurzew3nI8A+2pz7heEUYMD
	 xkWHJA0wRGPDu2cO1EtMl6YEojbGVMtsev4zC4zpkETlrv7PeRKe7gZydquh/oD2TZg2b
	 M8g61ZpEB4EKDGmWTDns/5LA8D5bizqYonx0N8mvxOXjQJvrjcnJMkgFWUp7H+YFuXsh0
	 m0w+0IlMYIc2iFhWPpLyBbAFoFsjMr+OwdGhzotQi2lBCFmvAaESevtDGBeazVuqEuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AKoHJI//";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2H75flq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6408606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6408606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKoHJI//;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R2H75flq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJoNF2668838
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=; b=AKoHJI//ix7l6juW
	11GCWF2Wl5hB15b9Xp2NvQtWXO0Lq1YXlv7rNMGYqP2pZq7PxmouMP35uL/yhZV1
	Wx2VZq1i+PapzVfiv6z7rO2WEFKCBear8dyIXamZfxGQvZBCZzSspNcFP/qOu3mk
	yAme3VtjDqbv+N58Aj69an4+DSHAaDCvmdXA5RGIlnM6+gS1+PaNzL1M93ohxp3m
	I6lH4aJLvVcjh/e+XHddKC4q6ohFn7IkHlvYeofkHPFeexcVAWRDJhptdaFc4CpF
	LsuvFwbine5tnYfJ9hCvn4rXf/+bKnEy1nfcuSAWHDw7Inr5RG6hHq9UKisi6ReT
	yFdsdA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0w9b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:32:13 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b3b7d66416so26792837b3.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796913132; x=1797517932; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
        b=R2H75flqJ0HfypwMVuphaIpTa49WIhZIlFBTI/tBQL+pZ2epxvDssJbhO7vIEUtein
         ivrdR/1DkX8wN8WsAc6+QGpwSzZk1d74ukZ2tIo07i3r+hRPOG06cM37vmBBuHFaY+ND
         vHZOwEHU4dxVj6xjNiCEoZoqwP5xY/ZlSzMCWQPf6IZ9qG+rhBDlg/GyFK1o6O9MFo9T
         tib2BKOFvJWH/VzgTjHLiMApm8Ik9XAfUwI7XanKB1akkEVcMthtd6JWLS2V84BvAQXj
         7fBZgBW0P7KKkCbmM202Tf0wOawHb+h4S5TrkHJbRbIBtlCoZ254xgdLR8J/VtsLXlrO
         tQow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913132; x=1797517932;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SytEZga/nCcA9SQnqHAdKEMCKmXOJ6DneAFLg/wZneQ=;
        b=OQ1G6DVrEYvqeEX1t86BMkFLi/NaDMt++9Spz+tTadUZRXdIfjlAHNYTXaeF1u6K8M
         CRht+I5ap+R41+WCpmtaJ/DXyvWLos64qknDi5Z7/gZcqxXigZnf3KeRL0cDgj5YoBO6
         0F1zvolv2GdkalBsNw7GWmYtwl6YX0UUwfMxpJWiq3ZRTSjTIBnlBmj5NOuJZnYD39lg
         o8C+ZVH0A/i96YKyrEWZM7uTK/rTwpoqDZ2GaKq11sj49OS5u+Gig3LsOc5ROrbhd9ie
         NIZWbsF3WzzlMggB175pXlj37KpG7e9F+HLETTv1zk/KOMyMbUHQq8QaSFpLogY0agzt
         v8CA==
X-Forwarded-Encrypted: i=1; AL+hErGYqO8CaoPzx5SlxsRY5zlRFe10ufyWJ8mgPvLKtLgujnCSXsMVHki14+1fdR/R7DvvGp5/d1hZxThzJ62S@vger.kernel.org
X-Gm-Message-State: APuU4Z89pd0k69QNehEymSpc6SoJCrdRJ8OANwPIQ9gM3mHE7r0cE6Yf
	QYcLNxaZqgZadNDEScxKKB+2fw6AdbKItFNN2VUOFrHP1n//kcI8sY57CMP//+qgEgTyM5tHuwC
	uSyTTrTLOBz/2+TLByeUeaMlZVrs+2D703gr1EEqMZnlYv1Su1RCqL+S23GzYQthVkV0N
X-Gm-Gg: AZFdTZdU/FCvu703peRMeosBl5JZDR5dgMouz9J0hlLDh9fXH1Azng998QqxL1EJj5X
	r41MMVIkxApg6c+ifu36BgiPdZ9QWH5sPF8zNw+N0MiZVQ3ZI6ukHQtZx6qZWCSnQ9glqKLQyvz
	UEkIaffW5jb4F6AOCeF1nT0U45Ug058YwDoZi9eCTE5JXhHaA9DTfBc3Bihdr6K1d7nfhC9lJTX
	06B0JqE1wDMs7ZqEuL/dYOdQqfwuvqFBhRWAtI1RMBk+PDFKtpeyBpqAxLft5qyhIj+4tuXlJJV
	nokDFC14Zm1T1U+1tbyuzP//H3luENGmRCzpc1OkTqZVRUmP4Q3+GJMHfsjyaPKN5OT6/Xvszaz
	v0f2y8fiGGGOzKTa6ymW8GgF5HE1HezHsUScn5EEV/0/gtDX5EyAcCx5bYCqGStvYdcMnWuQmny
	DHPwklGhL4qJYAz0A4LyBSgnFkBOA2TIvi51l8eWwaRJ2m
X-Received: by 2002:a05:690c:a58e:b0:8b3:7621:f691 with SMTP id 00721157ae682-8b735b13be6mr19974847b3.58.1796913132098;
        Thu, 10 Dec 2026 06:32:12 -0800 (PST)
X-Received: by 2002:a05:690c:a58e:b0:8b3:7621:f691 with SMTP id 00721157ae682-8b735b13be6mr19974527b3.58.1796913131410;
        Thu, 10 Dec 2026 06:32:11 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bad39sm25261637b3.27.2026.12.10.06.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:32:10 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject:
 Re: [PATCH v6 1/3] dt-bindings: media: Add CAMSS device for Hawi and Maili
In-Reply-To: <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:32:09 -0000
Message-ID: <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX+cXA1mVbs3Yk
 8DIFaQ0hb+JRUk3RjmgA5pq9+ZQpF+qoxhBzX61YVexag8umVj0VDo97QjytHTOX0d1t3YkOlrb
 i2+cJhBqMhbxbsPhvkd6VeX+UgIdFC0rfIPLZhHLVX6HZMXS6nAti7YXAKQ5HkTxX0qg0VsukIh
 6O5g8jlPdfrvzNWhqyyDT8bK1EVT0CRDC4nVfh5KI7ztvOKv4YrQis10uE0QsyrtgSuAjenh11N
 f1Luqc1meUvp9NwbqfQcod+B2HqeAZq3NTvw/FXj0RKMDNiWSVyZkKzp3gLvvIMPUHPh6Ef7H86
 n2ggyZLPydrnVHc7K8UQF7i/6i0c7fQ6ki90TUKjxxqMK5CaXub3/Qak6qJM4r2ZN44qeO0R5nN
 5fuwaSvkTfOqAbBOY3EGfemeaLiby+Gfi+UdqO0XzA85ebSMlVKpFGRhT9Dlr+MudpZ/kDECY1i
 De31/X2xosOnAN4CpBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX3LXK1HHdBA9K
 CV5T27A+xx0QfkjPYP6BOT9IIvv2NSyduRydYqbGN+Lj6NUe7llRHQZz4z0ao59C5ESfJf9wmN1
 J771zkX4ZjOA3YC0jzmUDyyj0ZgmHVY=
X-Proofpoint-ORIG-GUID: 4unNdaL6jTpRI5p01lGwdXbLkEvriF85
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ab7ed cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c-OOIIv4HYnJOzxZ69UA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: 4unNdaL6jTpRI5p01lGwdXbLkEvriF85
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
[...]
> +            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
> +                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;

These are the Kaanapali example's interrupts. On Hawi and Maili these
lines are ESPIs: GIC_ESPI 665, 667, 495, 669, 440, 497, 500, 521, 670
and 441, in the same order, which is what I used on the Maili MTP.
