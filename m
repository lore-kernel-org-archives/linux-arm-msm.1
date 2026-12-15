Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302514;
	b=JKfko2WgcgrFkh8iP7YsyqoUQe+d48Eb6mTAxPMDujmMg8N39GMQUHKfIZf4WBcsd6dG
	 QQMqA75nr1RFcThbZByNGvK8kRay4hPCZIdaYWW8Noz7hLEBMIAmbuiCDLq9XWp2HrhJM
	 27IAghxvYweh5+FjnO6QpTatwg9BGFMNZ+/ce2MWzeC3/PlLkDNH0gLog6oDxvfhrPcJw
	 eZOQQRPVIfCvWSizdehGB1pQxLeZWuz4yCa1Yzeu1mywembHmzI9IXNFPjEV4lXmjKt8R
	 E+1fkZCgX8E9z/w7NNe70MCUVzj3B4XhLLGAWFpFTA+cL4H39+u6oX/k5LynM+tdnZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
	b=h71+QAHcJXkst/bONPZaJOTPxCzp7PDKGBby9hr60jdL1yP3isMIyvyKx0yzs8VuAdx+
	 HJBvt910J3zzgoY/6LSQbmD9CBuLEI58uXJ9I8KZbAx4B3/M6tsko3KG6mqkheNznux/T
	 XdJexk3Y875pB2rPd25yscF5+3uJkCqQaOjVbFDkQE5HeFUGZfC2t3VJforz17jtjAtp3
	 46dyeppRQMg46w9Uo7gWxaQA8zNay1xu7A3aLKXhV97J1lNmtqIlonXH5XYMtyZ2z6id3
	 0azWDUAWGBskZOeLULCMoOw+9SohqdLOgn0vhhcgc6SK3abAAgdUJND6DW4j6YwrPMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7iJEwe6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrK8LXUf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED05D606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED05D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7iJEwe6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrK8LXUf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6hlT3178994
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SWSHJpXNmDjcrg6GdrkvvVV4
	68MZ/tF/EpYef1s5jlo=; b=F7iJEwe6GtfkSbgHpcVmJAlJvbakoCK4IUTBjqyL
	xvJI8HRl1Lo0y5zBBvlZYbJMFCvoSvWoo0PQTd1XuXl/c0U1npwRTzeU1qcWPbRf
	Dp0Ct+8b+QJ8bvN1Y+xWutcWOzpPB8P7HcjUlmnUo3o0m7gN3BHCejqyawUwgOBq
	BFOfuPb14kWN4LO7WKFJBZoM2QcfoP8GtShjoFc68QrqNE8b0Jxty5miSVrz0ygk
	qc5bIyVoVNFEqLX5ifcyxvWPz8Ch0GKDpBSKzFxKJQGAbli7L2LG6wVWf+gco6qG
	ZqEUYEnPy+C8PHS5vSxurNUps2YgeA3wakI2xfACfjsixQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98bncq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:41:53 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so259302eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 18:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797302512; x=1797907312; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
        b=VrK8LXUfGZxXPBKqqIse8zMnJzEHD181kp1MVPpayDc3T8gBtvbNBBQJ4H51AwYufT
         HcJpLJa/4MmcKoVq9h0+m1jcTuD5Y+KAvRlxGgx/ravmG0oivr5k9K3+dT/cXpNaCiQy
         DbQYqyn6QAzjXR6SdU1AA1+8O1Tnc8kQTOKfYVmYQUxt//lZNcDkcbrKM+19uoqgTkx8
         HvkPIzpUk2q5r44hx2s2QvsQKHc6aXwOAnbHWhMO5shCnqtAiE7K0/etqek0Y0MGWute
         jxuW8hdtTKTgpdXWp8q4miUX4IGyUrRSP6mOStoqRWNRB6aqMUiUTy7YqmiBs+mze8Dm
         yDOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302512; x=1797907312;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SWSHJpXNmDjcrg6GdrkvvVV468MZ/tF/EpYef1s5jlo=;
        b=xwN0NGqchbjAWm7VJ6NgLn4ZNG495635AQ0/wd+U02k6fhML+++8Xg+WL14RX/eZz5
         bq+clOiNEqW0Z/StOF0lX24Xm/SHuCGqJ7R4Hgv+/5psq+8dJTj0O3FnrgMDkLdOBndX
         K1MD7xsHWFNklxh/QLyITOz5lijrp7ksoSamKszqRu3avmkClUCVmfCQIweuN2rRQod+
         UXJKHnYLhYpHYgZNiubFnhH+VRXuYIehCF0bLildOqGSMiePKKkC1QR7D7yM3AX5Yvq+
         +2Pm3E/yHXP4lgYaSy/S1s5GQG0Vkw7puoWv+7ptaNFezyysxomd/iQJAceaIJoLNw95
         E67A==
X-Forwarded-Encrypted: i=1; AL+hErE2HPOPJzoAG2gJdJcvXVvW6O19czlezTnEB3xPiXUk/i5r8cKCTSpJmmYBmmgj51IRVz6qMU64Nm1ElcJ+@vger.kernel.org
X-Gm-Message-State: AB4q+uHhtM+1KIkrpjDa/owynmPfh0+OS29d1l830SPL1TjrVlCUl6+B
	OsJZE5UjsBxlZ/+21Hs1MQ9oJ+s/jmAPcSLaFxBeT56BdYMuNpZjUCWRiptvvsqrfQ5PMvKl/nF
	bvJkUILO2J/yqeUXrP4xOl/91h/DrJ15T5HMuA9z4rHfK2otsP7rYVlC7IihoQpP8tAqVD10YVV
	8O
X-Gm-Gg: AZFdTZdN1CLXe9a3ixbzOM7V25cBV44/53iaIcohOKcu0Qx/lPgH+6+QtT50b+4lMOw
	AvmcrOyFrABBlHcuP1+de1Ktktfk6DwTsVVD1uSvAhEU9BlK3dYzSbkQVi2DLuDe7QRMLWFEsHz
	Q8+EP++QItIKZGEXBK4WvDtZtuuMBV7sGlVfxMUCNGAIJoRgIZGVLvUuPbDqxPu+aOKcJzUPGcC
	ggbKDc0+/QAxl3jNoWfYr0pXHAfLEH6kLzleMaIzR7F26Be7YQ+HnRDbDM4zcz+xCCjUySTRIKe
	j0jE9ppGX4fJgN6Kz0UgmqaLFJuxbkAp6DbezTjIrlQ5YPot/kUScxRQnkkRTOp/QrbI6JNabBq
	/vMbl6VgI6Jz6K6jeigmrwDf4ejUFIkWtEJPJxgQhc0IQ9LEX4dqPWdZf4VQyp6fD1DWMYQkIvo
	G2i8QhgspcChA2jGKFZIBldDf2Yue9fIS0FB1kzEfy
X-Received: by 2002:a05:7300:4311:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a4036a0d6mr970279eec.0.1797302512338;
        Mon, 14 Dec 2026 18:41:52 -0800 (PST)
X-Received: by 2002:a05:7300:4311:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a4036a0d6mr970239eec.0.1797302511772;
        Mon, 14 Dec 2026 18:41:51 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3c38asm1690641eec.21.2026.12.14.18.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:41:51 -0800 (PST)
Date: Tue, 15 Dec 2026 10:41:42 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <ayCo5iu8zVS-Zsf6@YUANJIEY2.ap.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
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
In-Reply-To: <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20a8f1 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=nycW31lh1GQdb0rw7E4A:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 7XrVSxy9sCxgAUzAr3yoEyWQl_VCVWLJ
X-Proofpoint-ORIG-GUID: 7XrVSxy9sCxgAUzAr3yoEyWQl_VCVWLJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfXwcaRr26HIWnN
 jpdiY+nqN9D57b8uo67KmbBLMIdqWoNbCkTKzb0BPnXX4KdGVPaOQodNQerzPMDEwVAhIOSBCM5
 Hs2ZZ8bkSp+kF3IAbysP1QKYuJMtu6fbWoWxR5BVAndGC0t5J6jkzyf9syEYK1+0kWZszqc3O4L
 ui0GFe9mjs6jr3LpQLkAdRjcYpMRjd2gIRjs3rU2Z2AgkSR+fn25V6TOKxfhbxKe7oW1JXB2yh4
 bLo1kennDxoWgzMYA59Ia0vd0N4RiZcBAh0FT9wnQAXn0sZWaK25twsbD3Cq6ABrNYy0g+AS8bM
 /GFkS4oEozmVUvoZu74UliGmVOfo2gUTsrd8AfgrwquUHgoG7rFRIHS6zJkBVuSxrhnaAdN/nl6
 wkp0eifIyBGud9JFDZWkOoF+9Y+I5dHSnHQY8YNWLpRZV6hr//Hd8XePH4CYzItJrEC+bPdJiwo
 T9SnRvMC1Ik4DQsA5NQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfX/lqX3yNVlE31
 tJdo+GNXQJw24PYUnTvnXzTPTnQGn4NibWBCvZANyHDJvzZcgEdZbZh3XRmalSahS3/uSzHCyTw
 Spz69wtPfZWNeZnb77Rs0O7GNiZIL2M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150010

On Mon, Dec 14, 2026 at 03:01:21PM +0200, Abel Vesa wrote:
> On 26-12-14 15:17:06, Yuanjie Yang wrote:
> > Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
> > with the panel ID CHR 0x408c, to the list of known eDP panels so that it
> > gets the generic delays instead of the conservative defaults.
> > 
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> 
> Append the EDID to the commit message, like the latest commits.

Thanks for the review. I'm going to drop this patch in v2, as
discussed with Doug in the other reply on this patch. The EDID
behind CHR 0x408c is just Chrontel's default Boot ROM image, so the
ID doesn't identify the panel behind the bridge.

Thanks,
Yuanjie


