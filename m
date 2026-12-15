Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334748;
	b=r4ZS0tufDkugDq2J7ZhzcBJ+ahs86li3i5AErh6zry4hnPJtGj1rJKnLMeh4WfcVdHO6
	 NtF7GZMm/4bYYynBAbPT0S/uedVvZulQSJyBB64C+jzDWqTt8u/LBwVykpWHcgdzRE1D2
	 Crx5Q+YU7J/anttjZeFucm6r43aQfGgHdm6uSe//+Ad7DRraXtuRANjDv47RUdXw5tS7R
	 8Cc6Zv98Zk+80GLhmFJd8nf4Zp2STQDF3umxhJE5/mTCj32BPmYD6nfIGeJ8t+UGNbGEk
	 piQepUp/kd0V7nihrW3fAB/nTLFx9TvwDqIm06lRnReGBwvR4v/l8BIG6ZBTIliRKXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rVYgqPRxZ8F1xDIy7c7fVVEuxwm1sxP12P7M/HtyirI=;
	b=GW5CrhC4uj4V8iCrundmvovn1Wp+SZtsBXcdBf0riQow+N8Mr1SClKCADw7saUy9HSG7
	 R/9yg1eRIgzUm6r6/mhniv2iIKScOyC/gR2Ux6kffOebqn+g3Hx/xO6NG5VnAoJsS61na
	 drxkQ1EWf7IETxCSSLKlZheThTpfjv/cUqaei9EyUW1oYNvU26jyJ3useGbLTmEgRa5Ek
	 3W09nCBFJ+OpwVAaYx5x2gwoXpq5NEa3ngj7iR/dibDjDPUq6oAplsnUZrogift/TzNA4
	 QaQDkEd3nehjsXEimzPpanj3y0GBG7Gy8ceJkNHDm7TkJn5ahsm6BUIuECOkE1zROcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCf7mXiK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fyLhoSmF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA820606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA820606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCf7mXiK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fyLhoSmF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA3exI145789
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rVYgqPRxZ8F1xDIy7c7fVVEu
	xwm1sxP12P7M/HtyirI=; b=dCf7mXiKeQTEM4hrJ2hZBCgNu43tz2KpmXHQKuBU
	BF1r/MC8LigVK1p82TCa5GD3tDSaNnTPTBcKsuMpdk5jDoO2B6/WtZ/1gRDxMJ57
	2JV/LUTnLYimaSIHygU9rCQAC8a8/5C1CzJeATA6hUfHkmP+moxMQ8bkSYoIA4aD
	AdN9+EEpgiVd8wKHL3tUqIVOZqY52bFOhe21CmwxNmTl5HZyXTIjnWDgRHWnwG57
	6s9wH0E26J+jZaDrcNAgtpei0qhtdVEjt+xiwYF3zvJIBOgnKgM15WDosac4epl+
	KIQx2ziyEbyt7QrRkkN5EGszuzVCmFZkp5kfhhRBPl0ihw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhnng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:39:06 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so12257301cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334746; x=1797939546; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVYgqPRxZ8F1xDIy7c7fVVEuxwm1sxP12P7M/HtyirI=;
        b=fyLhoSmFDkw/fdqguevT2HI+WzxZSHR3r7dr4ZXQ/tYlrSj+6hkDJHStsxyBPVxIzV
         QCQf6bFZoD4z4J/DFqQWuwgLTU/qgOpBrcMP4bPII2Yijxo03AaIDojxlRKyKhmD/g63
         DaAQ8g2l1zXGvGFQLbMuro+GGkL3bRwgsRNh3uopoxc46Zmx4AtU8SrDNqe2aIINQhAU
         HTlIVqRNDHbjLMf2bmfmuufZc9G467gCkP6bnfXmo4Lo/RnzRRxw7wcg6Ogo/O0hprpl
         2y3UdPB5s+/kZtMwpKuWtvdt4srqmvOCJdReWyo3Z+yQcI+dMwQx3lE336JzfjpQ9Xr0
         6jmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334746; x=1797939546;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVYgqPRxZ8F1xDIy7c7fVVEuxwm1sxP12P7M/HtyirI=;
        b=zMAkMOS295qXPgkr3smMYsEa4y+r8YThGDE0V22UFGohctaEm/NNfYO6e1V3BaInDv
         2euTl/Z6qV5djYrFNSCRj1292iReu8e6IoRmx8WxW6GDJS5fy8HltIiBGeMCR/rpuR+J
         FF47TQEer7+vpErHm14t6rm6F9CTqzqHY2mw0UQM9JPVUT7ob97fBoHh+lXumOewhhnj
         VIU0Wtn5JbHFadCqUHjlYkCOt89/owa64QdHluwbcSoP2gPcZKGhCOZP44OmV0MNPyvE
         ji6cCOTG0eFqvp5aDeO0d0mSlqDhjUpEK3TAM8E3J8yiOEnqQkliRvzlRofxkqmWkLSt
         kyvw==
X-Forwarded-Encrypted: i=1; AL+hErEZmVAJtepBslho1ogKkmS2rj1kAMCCrlOFzPrck3Q8aC+wkkOSGg5zIDjzJkeq/+b20MhQrAjVbe/b06Qa@vger.kernel.org
X-Gm-Message-State: AB4q+uHjzIaR4T9IYWYxwfDuVHeFCAn6Q+LO2Y0ReIYam022yn6a+irZ
	j2yr5JeFPlOGdTcjgvj2QjKVKPWf953hmpweqPzhtA/XwWj3xTGbRxwXs4L1tEU+E+FMiJ73D0U
	pvioWtnI1FRr8Z+Lav0GHNiAA6tytCzf0YS9MAeaXfgHcTEr88LRD7KQ6p6yYobM6/uE/
X-Gm-Gg: AZFdTZcW/yVNxzeCqkyzC2yTHKuAFzjYIcNl2J7ynlaMJylqZxNJLUONGLxsz6WboUQ
	4WANDv+LWw4AzBfQEja98bo7vfwj827ez/pAdZfkOm6vVCdE36chBvKU7HdhzvM7p610GUL/3L0
	fYwkGQESDHpfAbxvJTYI2drUZwAmdWfbimkD9JYB5gQzkotTyM8E87iQZsAjqbOCfJ9sPXTVkCR
	VeD+hArJFpjZA5Is9ETVPrN2ksoUdOLyZpa8/eI3SeutsDzDDJpcuWtUrOKSATGyx+t2zsUjRim
	AdLHxYFDUJU1yq7fWh36P0pcjjMy35FI+qI8GP6vUFo0BqO3+ryBg+koB2e9oJ/2vRut+1mUsBG
	wZxXZb/fFbuUEjycMiFjWVPE++noKxtFZG4k1yLA4r3fQzUVfjgP4XEUTXRDqN/503jkos2UV
X-Received: by 2002:a05:622a:3cf:b0:55e:6256:245f with SMTP id d75a77b69052e-5603002e1bfmr39345301cf.16.1797334745840;
        Tue, 15 Dec 2026 03:39:05 -0800 (PST)
X-Received: by 2002:a05:622a:3cf:b0:55e:6256:245f with SMTP id d75a77b69052e-5603002e1bfmr39345041cf.16.1797334745323;
        Tue, 15 Dec 2026 03:39:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm69420825e9.6.2026.12.15.03.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:39:04 -0800 (PST)
Date: Tue, 15 Dec 2026 13:39:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v6] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
Message-ID: <spbrrgnjqrxom7m65cmmq6de3cr4l2gihtxs6263i7ppwcb6ck@zrcwfatgsawr>
References: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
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
In-Reply-To: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
X-Proofpoint-GUID: e3pW86uLiarC5A9ZQLyZ5zYC71V4mafX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX/545cSqwUfvz
 gTiPLjhafp8zo4v8i5edjXU/DwhjrrRMjWsR0s8sYA2YoSykbUgjIMaTgKSOmwGC0LV5MG/PMqx
 KfHoYDmzPf3MXCCA3RPFsVj4Kfc9LIEU/1BIlDqLirn5ZV5/ylLfJvEa8UQqqzuVSYRXpB7VZwq
 mf6TDQyosYeoXGSPXGKVfBvB05qTTHfTJg3/M4W/9aOfc66/zFGfVIokMRtoPJTazoqrnE+C5uB
 EUzgTZjiHzbhO3XYP1rXFcB+GSlnI50rZnz1JOZ+O8LnZ2vhGeRFammSxa+hXBPKeiCjr4lAKYH
 m+/Xuheo0AzmjqxmYsJU0ESPQl/UMm5CkHkk7L+Y7cVWYSDRx7ygqDEW17jNHj0S8rFjong7QsZ
 G6iDIS1RXHGiHXsI5vVlvGePGhqngDDWFackvAZF8ISJOxKLENfiHmhYGkkQeg336GIhjaIfBh9
 nk6GB3OykCguPRjTTyQ==
X-Proofpoint-ORIG-GUID: e3pW86uLiarC5A9ZQLyZ5zYC71V4mafX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX3PSd3WRZB+bN
 oOPwJEKVMo9W5qV9nt2Q9lEfy9Rgmp/vtpQ9JzZEreCpilZxpMSwV0NFtfVbMHkbM5IAgS39hZE
 FBxduzgwVWv51xf6MWSXhwsGt9QMUwA=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2126da cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=953T4oCqX_Q_AHbvp-sA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046

On 26-12-15 02:18:36, Gopikrishna Garmidi wrote:
> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
> built on the Mahua SoC. Most of the board follows the Qualcomm reference
> design. The keyboard, fan and platform profile sit behind the Surface
> Aggregator Module on uart22, same as on the Surface Laptop 7.
> 
> What works:
> - internal eDP panel (link capped at HBR, see below)
> - both USB-C ports, data and charging
> - USB multiport controller behind the two PTN3222 eUSB2 redrivers
> - Wi-Fi and Bluetooth (WCN7850)
> - speakers (2x WSA8845) and the two DMICs
> - NVMe
> - keyboard, fan and platform profile via SAM
> - touchpad and touchscreen (HID over I2C)
> - lid switch
> - GPU and GMU
> 
> The eDP link is limited to HBR because HBR2 link training fails on the
> current eDP PHY driver. Once the pending PHY driver fixes land, a
> follow-up patch will lift the limit.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
