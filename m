Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306866;
	b=bEZLLWvsXV7nhjo7mxPmGo3aclMMtBm5HhjW568ANf1AWXs9fvhzLV/rG+xOW9Wa05SF
	 MepVdl4S3OSn7k/EiRr8hbI5s04Z+UVso8BTWk1rCPE78psrxdeM9LR15maLUNMSx84qF
	 nQ+WX624Lmm8a0nHjQix2W/DAqs/44eVCJiHJKiziMT139OhqOHGAjx+bY7kuonIv2h6K
	 2q0V4XJvNoykjkb2mmfIjV3Jqsucd5Hx+FTh8b8oCKdAjvhK3tZwVwc6ZSem6ia90FJMD
	 ZvdiXFOvOZIBSd7kefl/M/tpxy062G1/NVl01lRYL7a9RA9lHDI2YikAY+eUggo+/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=;
	b=omig9sWfCRYNPFccLyH6pVfmJDGrYMow7RJUR8zDs49oNnk+Qb36xzDEVWQwUWnCFQHC
	 1FOKTPN+meG1c6tuD9CEl9dsHID9zgvL5bDeqNmoyvkjZKHL/6KQ7J/CfOei/18nb1+Fp
	 +8rhqz05fsT/Nwq2PaaTyhjPfd1qDqx2KPcRvYSsFCb9N7p3+LLf20nQlLDgyP9oM0B7r
	 Z6923aJJh5cvaXEugW5NXSKiOa44akB+TJtqgkkWTbxM77E60/5mE29NxvThqfe7jNA31
	 wIICHbUb/Jxm9NuoOYwVRcCUvcIIMhoJ1rrDz8gmPyCnRNnQkE6MMtKSjYUO8LEYNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QYy/0wGL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvuvRNI2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267A4606A33E
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 267A4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QYy/0wGL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvuvRNI2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmnMZ3803109
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:07:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=; b=QYy/0wGLhDBfVmQQ
	7KuMWVTv4PvVFBH6RW4SdTT9vcQQq7t/359ev5dHVq0AvX4Q6A6/7leLjwaC8b2P
	REaRoXvZh6hKw+qH4XwvwNOYivBHIxkab3nAnHJN2cikpq+W54vGYSWVO3lteK1b
	wiT4fZX1SSnO3v5tXAZqckFVPZHfwpbVR8ospupvHXgFrvbYcRSeHFA4Qu8yyaf3
	8GnsbFEae39D0aac6liLreatteXwCFiRQ9Y2uPjH5cD7BBuWPmhWTH4Zyvl1/fTW
	wFnLqetuTsyvwxcNEAZtC/oPXF3/dKcSmjeKd5uOEH6niHULGPIVxIuCB7/hn3Vj
	9dy9Zg==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7a7tj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:07:44 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57ea79a5cf3so864182b6e.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306864; x=1796911664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=;
        b=TvuvRNI2vW0LdikhZnn/rXxfQ8v3sTGvuiVWK4PV39oJb54i6HnqhgMf/mN7gOwYVE
         yQ7cGmL34z5iDWYddTROP2qdOesv2tAbFlNuIL1o9QQp3p1DNSXo13rHPa94wfiawWT3
         ZJDqnXobs24+8jCy8/+uZi0vkPlEn13mqrg8Z/3l/dxffYhgm35LOnMc98Pm/7rO1N6G
         u2aB8lsjiRi/W/+xqiadDFgLa0011pv12Bhpz6AkbdV67Ux7UZwik7XEY0ME96FWoVE8
         +nkfud0zQnBcidLdQLmAcNbZnb4Cc6bQxo5Bg2BPE905WaFqYVJz23UPi4GPGTELOEDy
         ziQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306864; x=1796911664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=;
        b=aC8OUjRnBy3sNBUK8Wv5GhSgkJPJMRASUDCyy3DOOS1HeFOr2gBq6BsCfoOEzSyf69
         oaLMpggm+yRd73R0PXtovsBUWRIqYF2zvpH4rQ1wnhNod5TASCeaFZsY4SsQiaZ0wnH0
         YoR1+mqZsn2+t7RarJxRxz6PgBuZT2dmWhFzpOf7208jxIVaHUxjIhGpNIuWLucXgyoG
         Ag5NCEBuq1sWMR6Od6chvq0hxwzPZKKlsQ/rxIFkyp1e91cdGz9ojjR64bTmMz5UMmo7
         /7+teSdTh53Qc71F4xqdWudKmf/J+WkHaGbGScDSFpvKGOI3sZjZes7l3v/r/GdgNp9F
         oJGQ==
X-Gm-Message-State: APuU4Z8xMTxR+yqLElaTU7A7tU0f/Ef6TDzcj20VINtWMDaYDSvf9zEM
	SzwjgybtoLxkqvpVS3PBCmwXfIguHYPosRS7gxCaGteAY1bZxanLP05LEw7Gf7HS8e8+uwSgBmu
	AL7vq7pNp0fUbzx6AkcmH5MI8G4PrvYf6tNVERnkdxwT51dWyvSgBG7LF5XwhT+oVp/Qi
X-Gm-Gg: AZFdTZfa2bAu/tE319RAXb9El8+1CQomCRjvunGmE569LnkizmgV76tK8RB54xP3OX3
	Txh2DTQAQypC2G/0l7DlNCcuPeK6BK/fSaRW62JJEJ3RhKDiP5pnVnCtIRxImi3JYftaAg0JOLr
	5cRx/G9w+3DOA+2EcMEca8LwIaa36biP7EXvF9x3grmS36QYU1xalq+ytiQIQbxqf72kmcNEpbV
	DYtaHMOVgW/bXc6nO5BuXKiuZQvnyAFByEi8vnNzcQj41/2BLMC8pFOuyOJsjM1NEcJVgoozTeF
	SzrvsaMbpoyLv8bDVqfxz8f8zdIDs931g1zBCdZ5LtfAXC92TTVICrDC2d1shk11vL5Uj0Xa7s6
	zSsCZzN8ay3m9H4IUQXl/xyabXI3zGmLVrmlLfWMBzWZbyjY+Az361o/8E7PmSr0+8HqKUA==
X-Received: by 2002:a05:6808:124a:b0:574:6f37:6720 with SMTP id 5614622812f47-57f0d13ea57mr2257618b6e.2.1796306863856;
        Thu, 03 Dec 2026 06:07:43 -0800 (PST)
X-Received: by 2002:a05:6808:124a:b0:574:6f37:6720 with SMTP id 5614622812f47-57f0d13ea57mr2257560b6e.2.1796306863395;
        Thu, 03 Dec 2026 06:07:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0776edsm10994312e87.73.2026.12.03.06.07.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:07:42 -0800 (PST)
Message-ID: <a126e3f7-c9b6-4162-818b-57d065cf18c5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:07:40 +0100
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
Subject: Re: [PATCH v9 03/11] arm64: dts: qcom: ipq5210: Introduce RDP504 NAND
 variant DT file
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-3-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-3-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX4HF2zkQPD+9T
 bPJ+FngrpKkydGrPSYRtoe4Tw26VoGEntGCJ+K3IZA781XtnHb0bUY+6KV6r7Z37X1eCmvnOeDd
 IgJ/YJhLNZMQWECog8wvNLSHHGanErG/kDlHf78O7xGoPU9iD3WA6y2aiimCJth21QnxMMIyDo6
 CIYWGAfZy4zwQr3LFgFAub8SqaVU3lcueiCypB8/rnoFikg7wC4V8tSj9GZOwkpm/RlKgF5pzEO
 h1NxcBhVAGjXfEpeD08A9Nptn0hE0a6BC1ctPjOkI95cKFHnNU7nS0PVUi/OamU0WazdVOZjOYA
 k+3t4p0wZWAo/1baJxPK4sVdWWU1qsVz7AF0hbKz9GMrv8yAg4W+tN6jZ82ZpDemxwiwXBDPg2Q
 NWF6AsAxs2uaknsh/u/a8LOxbsqgD1jcREA0mZpz3yah8IfcqTcWUVLxDKIzaTh3C5mPHgUKPzN
 MBZlvd5QzmjMepz6OhA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX2pH9dMeNnEQW
 IEZUpkt2BlrW1TxtZgFGfDNUeY6g68tlmjQqgl49e+CN2UicdeiW7ir1iFgT8PMbMgJvSfAGxe1
 m5XtPRWnBCrwOYBsGVIZ/oRJFmDFkOs=
X-Proofpoint-ORIG-GUID: 6yKeaWY3prvYr0fw_1rSv-sVtQLWMmiA
X-Proofpoint-GUID: 6yKeaWY3prvYr0fw_1rSv-sVtQLWMmiA
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1177b0 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=W3Df5E5sNX8DKAjKbO4A:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030056

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Add a DT file for the RDP504 NAND variant and include it in the Makefile.
> Enable QPIC NAND for the variant, and enable quad mode for it.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
