Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735485;
	b=Hrj1nJDjW2YJ3E/AeRun7QaTW63W3rTRkPjmvIUjXK1CrqEGBzDcv68XO4i+OMm9yESh
	 i+iN/jFGPjDjpMCdBq7Ja+xCEHg2T7oZIcnbDQngINL0IFUkK3Mf27BDiojT2mKDOUnWN
	 h6KZc8mOySSD46puxk0UeIYckirQKfR6lIGGu++i/909+z9lYYODoICurV4kU7nciKLaH
	 q82wngMlD65Phae86PzcFjgPqsNpjUhcaHao6eu69XumJTcNMY6hh55ahBPHNV9pFLgmw
	 WgNu7sOrhL55htxbAezq05i6YgJCKl+aGiRGcMhq87UJS0+sQDAgvNib3Z2SHHk9Kew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dj91Otf3GcpqoaZMxcF3oBnHnS4+XJB6bawAjN1lA0Y=;
	b=yY5PDRVAvZjc8a1j2R5cmMRWNao1ZiYE/z6KZN8KB/WidUdYvbeoTcVyhNBu/2uLf4Pk
	 NCxvL3mRHTnHW/Z7Q/Oda7/rqxwElhrBNYWmxwNnZ9Wonvi3eaBSNT5xijI6IGr6E3mgv
	 ZDPEF42KHIVvbjaY/3r0Xgm5FmSPKjmSvzlKtqbxINIcZGs3oAIdU1AA2H3iVphdZwUqV
	 OKNwmXyYYS5/W7/XcBSWZIyongW+Xw8fz+r1EeOlt8wxpdcRYmn7KiwFW12dXW8qLTWgJ
	 dAWPeWU2nUKBXbGZ18bdtAw5BSY31ga87Vk5YSWB7AYo3Hka9+a2XLBSnqtneGccZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S9I3oq/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SNkw0fu/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21D1606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21D1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9I3oq/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNkw0fu/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBFOE2830556
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:11:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dj91Otf3GcpqoaZMxcF3oBnH
	nS4+XJB6bawAjN1lA0Y=; b=S9I3oq/Xyutptvg6TaRZ3Zox8JrZ+R/L/Z1RSHmE
	2wWhzvtk3hYrWtFcGWffP1fA/aSZVoAyCHwNKuoP+/ckH/admud4DYZC9Zh5SJ+r
	6q5EptoCVC0XbGPxvTSeD/goXQ/7jEupb7HvQ+na17r605GrGtO1G49nqeBgDzwz
	ZOxaYBmZYH11S8W0Hhi+t4wY4tpPO6xeaMvEhRsfMroxfnd9jsr5JvS3N3XrR6Ua
	QaxGTTYGI+OqoeS/AFc5axWUHdSak/srnOe7c0BYvBCSE2cW5yE9ZIMDLBOhlvhz
	jt82SRn/bkO6PISEBfLL/6SJj6VwMVHtQzIAucygFUOKUg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcu6xw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:11:23 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92106c98714so91740096d6.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735483; x=1797340283; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dj91Otf3GcpqoaZMxcF3oBnHnS4+XJB6bawAjN1lA0Y=;
        b=SNkw0fu/i0cGvdx3siPPHRsWTs4OdXsxm9CbznJgECzH9kyNDPNB9p0NPYvbL7fze9
         hfw91xnNe0TmDJbSBIf5aKVfUAC7iI0hFivIBHQxfT0mK6GKKMIBk9uRQTSLjekBZPvH
         J5H9MHaYjpijqKszdPn1Eg1lxd+GzdnzGk8IOjA226Ws84ZrLQhjBblStzNOEVivAHoc
         Vxx/UXvwAl6MH0+R3hKr/2KUGk+355PiUidRgx4M29uDGa2ui6MVvMEjULpdwijeGt/m
         5h2gaRV0rC+LeetQw+J25txvoK2tReuJwTBnVFJfYn6qMm1tlDLWzF8EcTG9/wbOXSaS
         sTRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735483; x=1797340283;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dj91Otf3GcpqoaZMxcF3oBnHnS4+XJB6bawAjN1lA0Y=;
        b=ENnRO9MrBHb8ySVbXZmDI/rYDT0VEovRq1xCl6iabV8OkF8tM5kCNL/mNYhIQZV52S
         EOj5azBPFOLOaXDMZ7tnq91LX4coJIO/nH2jCw1xWVNZOOhmn0BgNbCBbtK58enrX70p
         vfluOAdtFxYxFmsrN1M7VizTcaRCuL8BjZQU4Rl5luBOzwTeSsTCoIqB/PjUz6qixF5c
         77Hmhnpf31rFadHmf4jqk7W7dNdQZ2NhJJv0ekiFt5Iv/Vt9z02cvy7nz5i3dgLMfjyV
         z9Fh0uG5eS12qWH4H+H7lNgLmboBFDchDh6QB8nq4fN9kYe0ZzQsh0qpLsrtIvVb5LHK
         8lDw==
X-Forwarded-Encrypted: i=1; AL+hErH86Vu/ekEc0Lq3BYQOulNN9Ypxxe8eMUnFWaFuEngjxjWkUREZOnBXpee5z9lzKRv79+pWbw+4Tuh4ZFVf@vger.kernel.org
X-Gm-Message-State: APuU4Z8oka0gBLTA6iTpnH6Ylkd8/Oqt95NrHBDMUqrSwhh8baBaDjdS
	7s43fVrjvILsAFjUXrhwRXZk34J9WEVJz09BGV/fnReiRvCzIyur5bP9dbo0omhz4zhu9CLwFjp
	RAw4nmYvTeIn+af6iKNv/ZeC7y0hP758XH5cPM1dSZvnxEvZzc32nVgjGHgA/c85SbbeD
X-Gm-Gg: AZFdTZcvJmUbDtSwuJbOYA4wJwOn8BImEupaTBCFuG+op3n+74giluMf2AmDfRmb4/0
	wuhTaqwR60NDNx6ZEmGyhLEEW9rGoYO0pRkhatCBYq/9kQ3ZuxrIWiBpkVbZgbFuz+O8ZAd1Yfz
	xFDNr0m5nHC4GMUfeXlxsF/7Td0vHSWI9TghWDJ3KzPhph0lCpDX+Rgq3W/+C9ArEm3ud+tm+PM
	7qsp2TwhK8uCAif14Yu9S1f9kQaGkRjpfD/2YbD1HCkCZ+hf2dxHzqlRlUcgf7/bxl8AnmDENvc
	Y18iNImgR/u1JcI1+Dz/R71Rb8IRdDY1qBnfggQnMpt/S7LQ2Kd/3mkmxl/LW3W4pmLq2G77IjY
	+Hw1SXySxJZFHVSCgigaiMRYHHTpUFBLkr72ZoZL10Xh6EsHNxRSUO8icw22GBw==
X-Received: by 2002:a05:620a:6407:b0:93e:c12c:43ff with SMTP id af79cd13be357-94a82f4abe5mr1969610485a.76.1796735482617;
        Tue, 08 Dec 2026 05:11:22 -0800 (PST)
X-Received: by 2002:a05:620a:6407:b0:93e:c12c:43ff with SMTP id af79cd13be357-94a82f4abe5mr1969601885a.76.1796735481666;
        Tue, 08 Dec 2026 05:11:21 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f6cb4asm29242085e9.4.2026.12.08.05.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:20 -0800 (PST)
Date: Tue, 8 Dec 2026 15:11:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v5 01/11] soc: qcom: socinfo: Define the SM8845 SoC ID
Message-ID: <ogflcgcvl4up6yq4zy5rpdm67tpapb2qugce6bzmoisobythyh@bcwbjywg2ozi>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-1-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-1-144801dfad7f@yahoo.com>
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1801fb cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=mnGMehLTTnrgF2KkVicA:9 a=CjuIK1q_8ugA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: r92eYcf_J0llc0Xuvy5VPdrBFx32dpq-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX5wZiALJuJdkI
 PV7BWu5HEyZRD8TtWc/QPE1u0GpPm5yUW/tLJfApNYp+9EwPQap9QznQRc/noxpkm+fP8lU/EIo
 pt6XW5DsNqkGj+/Dfm/wfFD+mUtxrABt4f9s2wT+d262idwdnvMl+4XGQovl4zHLlKMzB4pp+Ga
 R6z7CaddilX20v2nUvhx0aW5JM/PqDoWhm+BiWNLW3Nd6aEUm9L2bdc1Si3EcUVzSL2g8AcKnTQ
 ZWq6ndx3X3u4OIAAMZ/KsmB3tT3zkktuGjc0+98OCMWyzK2WdPf3/gNoUVtKGxmymTioUnlXEsu
 +lBMG7zkWEuB9XjugfNjSVfjIgeah7aduPNEeIOBFpQkgp06Kr3smNDZWxzgR3p7igE3T3xQrGV
 CEFEQ2/vGv3mCWOc0Qb3EljNZFcTmTRJwkPOXAmNlQIuD/5VNt84u+Ao913WjCOA9GWNB0TnQH9
 Oh+zly3zMaJLj+CYnMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX4yL/CTCbzToi
 qky78ELebQmByuKZ1nqigxoIKEIzZsGOvbbqQ1VX82gJSeZwUhUPyEA9W+d0gXn+xOPigvaYAEM
 KCPv3lWLIuL5wtdcix4jWNc1lSkaVyo=
X-Proofpoint-GUID: r92eYcf_J0llc0Xuvy5VPdrBFx32dpq-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:21, Venkat Yadlapati wrote:
> Add the ID of the Qualcomm SM8845 (Molokai), a variant of the SM8850
> (Kaanapali), as the Motorola Signature reports it in SMEM. socinfo uses
> it to report the SoC by name.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
