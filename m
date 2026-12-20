Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738356;
	b=ez8h7xRM4npY+363ehzcM2fnUxhSqwLwFj3pkO0LrrrhfaU5RLWYy4YX2B+zd0m6YFd4
	 sPCKNa2irC/viFEvRvy42/GsQ3+Ub8IcSXPGb2XiVU+ggnjshMS0jPplBNmx08W9VntuB
	 G9uPzv5maOCaDapmFtx2/6tQa1zxFAmiUhZfwxG4dnzWNHooxKIV6+x/G/ZfmnXuquV9r
	 BcCxjROtlNSS7izwceqSzE4lmRS1GbS9HQOIgV+byEVWfVIs6OXu+A1fwE12pZ70nzZr0
	 RHbXQLyAIjDqviw39YAJGieByfvFpnNCiNQO1rBV6+pon4pgxUOCNRy8nHbIwZoHIHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=;
	b=sa2cR26aBADXYhLq67YnF3ybtt35YwT8qOgRnDevpFGG1Rxm/byyJUb3WtF9h5wIaFk/
	 6/if4qnAYXhXmT1ww7jUClur/1oKEN4DIVJYc+fPy8G/x0mdNld58X4gUsyfUSOABldMb
	 2cqtXmDQYROg/HIPHUoGrmnKZ5GEWH5DOuwjfNp23pv9xqY0JAg7220wjEA0XGp3ZgEUr
	 Cd/RbOgvZ808bPF72BOp42OQXI35cVkXU09gRcy3gxvsFEfVqsv3AX452LCNNjZAMqqc+
	 5Mhx8mVQF7k92onwz87sAJqFusZAqg1rXGNjQjSrAEtAtk6XOBrP4Y7pA01mTVV/ePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUFGhrY1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KVkX7OlT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF06606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 03:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUFGhrY1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KVkX7OlT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK2lCSt3262718
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 03:45:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=; b=mUFGhrY1EHC/4wVd
	IX+aX38ur7pyrlwE/pOhZdgeoutYRdliJmm2HG++ZDg90cxteucEb2I0VjynhhJ5
	tKEBUoDUnZODw9TUeWfOhnUHrXp1dolOHeZY/9N+rIeLf+DIkBCY7fKy8320oSqo
	3Gkasw41SRRze0dmWMKAofBObsSqvuSMQ+xKagVZeHHfsQY0gOKVn/aTMLW1RqGZ
	7TBtLfIPOdNv0BpI2Kc9LwOy5VhW3vA9BQELacSBlJKpE6YVXipqWW9aYRohrl26
	XSc4WV7pJno9qM4JQwML7tk/nc7rxYNOMFd0tvuJxxtJYotAibsfgb1KlrFZm/f6
	Ua7DQA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmetrum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 03:45:54 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-680accf4d57so5661378d50.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797738353; x=1798343153; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=;
        b=KVkX7OlTYT2R0NKMU623pdvDQl+C4LwHyPQTsLG5peMbAA3Ro7uUUdX6m55BG3efOM
         HFjWZz0C4MAxsYCTJDIoRiZHMVYHYvzR24N8QZZvRxznTdwf75TB1Ei7HxUJc2pRXIqY
         M/V2bburvLeqgNIqasre0dqa34AUSv7j9B+KpbFPHq/OatPQShQown9scmXZyRJcgfCF
         QyCpLB/w8kvAMyhcM6fT0LTtp9ZCJIkCJUijYJZvbscSfzHxO6dUarvf0OBVQGhnAayt
         jNw9qYKmbz+vhx7brVWgACBYeHUmrplVqV2PkePUtY2nQgOmgOax/tSIWskFvtL7xdAp
         sQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797738353; x=1798343153;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mO+8R7zNwA1i5Jbxzo4hlG3ecP/fM2Qu9W4lIPzmqdo=;
        b=O6DURGAK5oZVa85RZmfT5umZVwmRphekzxWKvblTwDIJyzIUI3O6b4IC2Uvuc+fRux
         q0Wkf+JSTlVXWWb8NUELdshey40yd5GOfr0M4XAw4hauxiAYk4cTF9BJsldlTUGdzp63
         ipz8QiMXi27r4js9ngSaw+DmAfVRO9qecnDE5yjG9Fa4MywUhyCqSq7xL4rkC4vRHB/u
         oY0ZWl5iLSpk3aAmm3zOmi3Nq6vdKXQ+Vs8T5rySyBj7uOYaT6QrJ/v3E4scHxUM0jWG
         Ch7cHn7biUR5hKrgCATExDxQanMbfYHfixDtiOHuWwwXDXxHpoa4jDWhGV8tc8i2F5XF
         RT9w==
X-Forwarded-Encrypted: i=1; AL+hErH9gu8+r2mfpW0E8PxNFkW1giIN4V06nedOew5KwHG1UtFd5cfqMYcN8Ff7txQA7ClkigUUBtYkO5n2lmFi@vger.kernel.org
X-Gm-Message-State: AB4q+uEFvls96dowpUPknwM7oLzJLSkQXLHqgT3UylYp6YLMMH4vnngY
	SvDdZC0WOShVWxdYZNbDfKI0HEOusZfsQsjlZR2OlvhD//k7pWRo7/cX4/DPkiaK+131XOLE6L8
	IayI/1rT/s47WHeuVQbrPh9cuT6e8UP/mhiaP1b53QuRr8WE4OeYuAnjK9AGkxbGnyQAA
X-Gm-Gg: AZFdTZfGO5aL+YwNPTqrxzU6WHk/tVk0xYkPiiIqn1hAXdMyeTc7/SVjpfNZ13j8R89
	x7Zh0spwQhpRqWKLQoWqBZZHIjR720YlnAVQNQP57KYDBACQp9+Fv6lqxv3AW+kPV/NQ+pyTYP5
	r+Rab3ZPnN9qoMthRt2X2Ql77w3WXPgh+r93PB51TJNqe0SkHCbHH1GdRpMqxGvPW/qV2E0041E
	xN4x1HTNDSvHo3aA39TbjwC25Cja1a7Hyig4RrP/1CbFBCpm2AnfoKwl15hRk2S2sNmqICIwWoV
	USWlF8SjXbAmMtGUdWsQOIVXiDFBFIjCfgF8KibCFrvOMqWEq9juQ3S8qlhnUZSTRN/PjaXA4fy
	ZrYMueQqWcC0cpz3g6ufbzZcgABWnHgetaN10KMl1gGmUxdwAjuYzMmq4mRmAvxB234oWN9bgpy
	M71hRzTggQJeqEu1aOD4vmQ2yXj8hyHpWrB50/5xhbc2R52Y+wsXKTwX8=
X-Received: by 2002:a05:690e:4854:10b0:67d:b898:4b38 with SMTP id 956f58d0204a3-681d97264c2mr752063d50.9.1797738353287;
        Sat, 19 Dec 2026 19:45:53 -0800 (PST)
X-Received: by 2002:a05:690e:4854:10b0:67d:b898:4b38 with SMTP id 956f58d0204a3-681d97264c2mr752060d50.9.1797738352697;
        Sat, 19 Dec 2026 19:45:52 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm848905d50.21.2026.12.19.19.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:45:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Mostafa Saleh <smostafa@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        dmaengine@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] dmaengine: qcom: bam_dma: Fixes for unbind
In-Reply-To: <20261209125839.203681-1-smostafa@google.com>
References: <20261209125839.203681-1-smostafa@google.com>
Date: Sun, 20 Dec 2026 03:45:50 -0000
Message-ID: <179773835029.71086.3911224708996969881@oss.qualcomm.com>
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
X-Proofpoint-GUID: RXUK44yj0i9U5lj4qLmF4--poiZ6_9ra
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAxMyBTYWx0ZWRfX6+wgspvrplvy
 XemhLrLY5NLD61bx15K0XXZM1h6Q/RaDYkZicKwbFqG8cmEfDzyWtx7jEfF11m8cNljBDocUEZW
 6pNd0++vZ7Ww2r88ZGIR9oU/vSCubA8dPSVzdjTx3D/NG5Xqj23JnSuhvDLPnQdFYwd2XtqA+MM
 eI04inelpg98oSiN1hq65PZb59KGO21VL7c0HPbRQwsuSwlXjSace45HjUAnbyAD3UFEZLOeAu+
 Nd2NOSf/hvqmVHR/2cI58hdScvtrPSKNewoAiUh9E2TCVKle5BIPnOIySrN88Ur/4UhZCaikFhZ
 N7/VDQnFbJF06CymHNyEXYN9CcOh4g+O1lDf3KxdsqdDnfMPkG/nioUou6nq960DgSG8XpCpptf
 ianuEEt07RbpU+Ld/pdzJYJdZo+hmJqkcLdskceot/V3GTKKCQVvHbjTfutbtNg+wem8ZiY/pvM
 lnbfVcTdNQbPJQ/u4zg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b274f72 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=FM8VKX9Q38XzqTfzZ1cA:9 a=iEaoyaKV8zrWfXJKMxShqVELOMo=:19
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-ORIG-GUID: RXUK44yj0i9U5lj4qLmF4--poiZ6_9ra
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAxMyBTYWx0ZWRfX3nZrMJp48IZo
 UIdlg6dvCBN/RX50Y5KyFD8VGq2Gal3J0RbzfAqHnSr8w2C52gvIyVPn0lGQHC7dOtHdG8+wRf8
 gP9xmSISRo2c/+fMYHrDjYjxNV4NjRA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200013

On Wed, Dec 09, 2026 at 12:58:37PM +0000, Mostafa Saleh wrote:
> On Lenovo Mini-x Gen 10 (X1P42100 based) I am using VFIO-platform [1]
> to assign the QCE/BAM to VMs.

Tested on a Qualcomm Nord Ride board with next-20261218. Without this
series, unbinding the CRYPTO0 BAM after removing qce resets the SoC.
With it the unbind completes, and rebinding the BAM and reloading qce
brings the engine back.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Nord Ride Embedded
