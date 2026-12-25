Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798171736;
	b=1hcgwMSuH2wan8wevCN3Q3R2/PY12ip2fyS0VlFmyJ3/7cckMRdCZsK8LOQMunWDqXsM
	 6GtoHoOJReF40DmrlJfbw4YYDlblwfmRuatV1J4qI4LoGDP9QH68ysmH0+EIhqREZRu0w
	 YbwAs32Q6RKWlvU+XAGSl4YJkIAAnhZelD7Y57DQxHYPNEgyIHhb5QPeaQB+d/rwccb9K
	 7hTZgCcdV0XiKgIHFiWyNdHVl6wVjYyXGDFfL7Mn5IAr4WxD/vPvrQOWJMW77dN/cNrDF
	 Q+ZQ0qa0Zi3qvklNizE26D7s3kpw8lpB3VkMOpiVArkrkyFh+U8ptFrAE6HGzCv1B0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=;
	b=HmroDksDL8e0uUJ+vZBptTv/mDUEtgOkLjYzQaroge9Y9x6AHH5dSPImrY8sxy6nBLCH
	 1+y4+Gz/mVtw8UpLIbv/zWbZz4qXt7nlW21XMH3VswNPirIDvpQxOfDO6YVBUMfPRGV6/
	 +NSA5DWb2uOj1Am4/0j8FUXyZbk6G9XljM5/CQIdXtfft/10tV/riWYn8L5t18Oby3JGo
	 YMq7iRJlNbAiXNcuV15T+N3SoR9uUldUzpzF9/QWCN7cYHBMoMsf5OLQ8DPP0vqNhp7L/
	 D0Li0fi/SME4n6ulCsFLoo5pqjnx7o7Dk3NhNtWJI1g7CgjvI+WUOI2xhgbLEyx3iVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3mLVMqY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NncZ8Ypt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6E7606A321
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 04:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C6E7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3mLVMqY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NncZ8Ypt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41IMh2589048
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 04:08:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=; b=B3
	mLVMqYE+UaiIku0nZmol8t6l1eToPgmIyUTMYaT+mkxhHaJqkNVZHHjNddeYr9nO
	wgWriv89RgliE6POyKsLt7hiLmLbzX2Jknk76K+DrBWMqttEwNNSWVYia2vzpS6k
	jKGfVhgU/d1Lr34OLyj+CP3jgGxfH7AuXjs6tVO7u6GjhkVg4cZ+0KIce5KQONAD
	YdegWnVp6E6V2UvJzbvI3dzI+9zvYQNze+WDE4GPJZaOGzVql5Zv9eEHRZdu8wX9
	mPrbrBR93GYmX0QWMIka7fPU7swQjwjmgfUiMCvpthr94xEsEsiUdZpkdtNwI+oK
	CODqDmM9PznHEztUu/4A==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug8k4w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 04:08:54 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b9156a9ec9so31481747b3.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 20:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798171733; x=1798776533; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=;
        b=NncZ8YptrHQEajXqugxhLp+SX5OKHXz0kYAsaO12KXzEIjcvYQHmT4HdGueXWfmiCR
         3Fs1A6JG2aL+BQutUihJ+jbL2AMyJfXFaFOvaQcwhg70CZy24r1Sm2KvffehlBb4RVlk
         bAjBDv05oQkrM34AcJ1nLKPKMseNQkdmd0VN3Q/MrvGK+z4TUPf6C9ciIZGW0iEVE/Nq
         kSlGg4Wr5FfkBC/roPFNq8o62vahMmNz/HZcsVFqc62+wTcXKoyxmjBCF2BKz0ZskXSh
         VP6Yli4Hk4jYu+ZunRwOhKLMpExOIFv5qpbWYh3pxd+Woum6+a+SY5AHOQTJ77KxtmHT
         T0lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171733; x=1798776533;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=;
        b=X7asX50xLeMapZ9yZTzowve+KTYV1oQsuBvIf8/53/WsVj8sYu9XXNRpErV5h2UUaM
         liThjZqIxTBQtDraaXBj5D9SlE7vYIbsMMLygJZ0NcqRjJfNClMv8A4L1oDkg3XBcvjJ
         kLyS3L/fTKvuJnnMdD+z9CDvXwVPGM3geiCuhcurf414pZnIO9Qw22gxNYCWc9ljWZY0
         tgd/w0Wd41pCa0iR4QaWEpC4WaIOVEg94LaTLEz0s17PRWmz7ufE/rHyFbSpt+85Vktb
         fYZGPgSszoPwGk+BfHDdy0Tzx/0cOUQBkse1TimfeAAJJo3kE4gNnFNs+VA4GaP9plRF
         hpqQ==
X-Forwarded-Encrypted: i=1; AL+hErEaAKcf48/m7GmWl2jc3KRGGXgGavY1KFe6YqclcGCCsjQTb28rjATOqU9THtNqE+qC7JrikuTVvL4C6YCj@vger.kernel.org
X-Gm-Message-State: AB4q+uH3/Rjfe3q1wQkf3N/p1Nslwl2Bclg06474EcbxVKom1NeDov3i
	wHM+NOztMGQ5d6brBrGCYpJYtuRmq9WpUFIqrf7ipi+XLEDLkYl9EIeQUVtequ1PibXIW3+CUf5
	bkx7glHqrB56uK6JGnTpWS5/gcve84nYSNK9/knw3wJ1MmdNBElGcZCOJLN8y8+7cxwlJ
X-Gm-Gg: AZFdTZdLkXy6sr5/ghnXg6g3p7XYbNn2HJy0Zkozbucv0AlcJLIIfr3oY6V4jltZ1fG
	8gQDJEyVilkUDX9BDGQTiAMtORtkzDT0Rz/3xnGa2UX7hPiI76jmJbSzROF+vrFnQW0BqOek9tQ
	rolQW2KRtR5GACeIPurK5QB5ead4MNPeT6QOlskbMODkbV7e2hCk+nH1PpSMukJkUgB1YxzIL5G
	7SMFGoWPEkLuus0nqFy3KWWJPNl11H9QDduYtgyoCARvPsEKGlW8z0QBTEW786UQo6Ugbnjb3Dt
	oaR1p4G/CN0mHtYUfCignx9C6UHqGQn5TRUnSdquQsZX+qcWuEdUHOuctCIT2FK6S5f2dCxZMkc
	gReMcKrMSFwsFQOGaFKHOmL7cwJSXSr2Dwr4GEU7fzgfOd64d4wLlkx3h+ynoxNRD50ZDkG3vdL
	Hg9TXcceg+L9ZURlcgFT/kszVdkJhNxATiO5LrybvLRL9s4F1kxHy9GJU=
X-Received: by 2002:a05:690c:c504:b0:8b9:22d8:5c73 with SMTP id 00721157ae682-8b922d85f98mr31919917b3.12.1798171732786;
        Thu, 24 Dec 2026 20:08:52 -0800 (PST)
X-Received: by 2002:a05:690c:c504:b0:8b9:22d8:5c73 with SMTP id 00721157ae682-8b922d85f98mr31919847b3.12.1798171732270;
        Thu, 24 Dec 2026 20:08:52 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed0864sm84996307b3.26.2026.12.24.20.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:08:51 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line lookup in buf_done
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com> <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:08:49 -0500
Message-ID: <179817172957.40631.18136805511450976821@oss.qualcomm.com>
X-Proofpoint-GUID: y5d0hsf4P2OQL-J9jbxoWHPtp5D_dTVo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNiBTYWx0ZWRfXx9ZwSOnED3bz
 NuvKJFJWZtmnBfLIvgoDM0WkgjwwVuxnmSy0ImRs5Jct86cy8XMQ/de7zPMUWlOCWq6RyqpIfnz
 RVKiD3hfenNu+nm8lJEJmIgpLIdU3cpXeQXTGruEmGTgRPRATi66GeVLsyi60qPyXeKQH2cCpBK
 K1vHLKLmpCvUi8UE2q2HGcpP1SGTo9IN0ek0CpG2BDkw7GDYnQtzhcmlFlvY3XkcxUTst4Tux8I
 /0G4eZ53BpNiTvzrR/qkX1ZYwXQtZpH+NUqGd8QGoDTWFSo/o2ZgbZCqNjMzEsiv50av6MLZkOW
 tk9fAnQha925980N7q/rHIt9TZmz3bB14CgUXLEfRgW4CXv2KJxW46XE00EBjxAETT88MhBraDD
 tbbFr3eA3h0/MAFEmsRrowWkwTlChUc6gkt004flxK1bvcBK3qhyOOwdqhktjFBkemRtsE4+nsN
 B+2r/zLaCEcI7OI49aA==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2dec56 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=9tXNMWR2cBkxS_csEIwA:9 a=kA6IBgd4cpdPkAWqgNAz:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNiBTYWx0ZWRfX0jpJ1zSgYx3s
 Z5actl/Pkpu430im91KKxomNMAfpECd1L1ny3wYonzcOjcQiIeowCiUTxnsTBaYBVm8k44+xlzj
 vHpyhXrkDH6EZ9bBb7Lp4oiny8Ix2Ds=
X-Proofpoint-ORIG-GUID: y5d0hsf4P2OQL-J9jbxoWHPtp5D_dTVo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250016
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Fri, Dec 18, 2026 at 05:14:38PM +0800, Wenmeng Liu wrote:
> [...]
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.

Stopping a stream in a loop on the Lemans EVK crashes next-20261221
within 300 stops [1]. With this patch it survives 20000 [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/750517#L7291
[2] https://lava.infra.foundries.io/scheduler/job/750488#L7409
